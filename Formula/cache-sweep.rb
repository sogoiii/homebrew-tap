class CacheSweep < Formula
    desc "Fast TUI for finding and deleting dependency/cache folders"
    homepage "https://github.com/sogoiii/cache-sweep"
    url "https://github.com/sogoiii/cache-sweep/archive/refs/tags/v1.0.0.tar.gz"
    sha256 "76f7a95c558b4f5475a5cec8e7c7d141474eecbeba6b13b5b36570ed21e7cc5d"
    license "MIT"

    depends_on "rust" => :build

    def install
      system "cargo", "install", *std_cargo_args
    end

    test do
      assert_match "cache-sweep", shell_output("#{bin}/cache-sweep --version")
    end
  end
