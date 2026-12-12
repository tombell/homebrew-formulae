class Dragoon < Formula
  desc "Jump to frequently visited directories in Fish, Bash and Zsh"
  homepage "https://github.com/tombell/dragoon"

  url "https://github.com/tombell/dragoon.git",
      tag:      "v0.1.1",
      revision: "14d669ea0d9b1b92f3e551b53c2c3189f0bef6e1"
  head "https://github.com/tombell/dragoon.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    release = build.head? ? "HEAD" : "v#{version}"
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{release}"), "./cmd/dragoon"

    prefix.install_metafiles
  end

  test do
    assert_equal "dragoon v#{version}", shell_output("#{bin}/dragoon --version").chomp unless build.head?

    ENV["DRAGOON_DATA_DIR"] = testpath / "history"
    (testpath / "work").mkpath
    system bin / "dragoon", "add", testpath / "work"
    assert_equal (testpath / "work").to_s, shell_output("#{bin}/dragoon query work").chomp
  end
end
