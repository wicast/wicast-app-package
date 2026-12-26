cask "blood" do
  version "0.0.23"
  sha256 "f211878a859e2c230a952092a10b07979783afc18d68ab321f4ea927c3e34355"

  url "https://github.com/anomalyco/blood/releases/download/v#{version}/blood-#{version}-macos-arm64.tar.gz"
  name "Blood"
  desc "Compiler toolchain for the Blood programming language"
  homepage "https://blood-lang.org"

  livecheck do
    url "https://api.github.com/repos/anomalyco/blood/releases/latest"
    strategy :json do |json|
      json["tag_name"]&.delete_prefix("v")
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  binary "blood"
end
