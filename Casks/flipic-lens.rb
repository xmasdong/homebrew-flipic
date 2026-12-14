cask "flipic-lens" do
  version "1.0.87"
  sha256 "719587f50c27abf5c9b0329e13de4f06c2d3332d568b1890687226bfcbc958f0"

  url "https://github.com/xmasdong/flipic/releases/download/v#{version}/Flipic-#{version}.dmg"
  name "Flipic Lens"
  desc "Photo viewer and culling tool for photographers"
  homepage "https://flipic.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Flipic Lens.app"

  zap trash: [
    "~/Library/Application Support/Flipic",
    "~/Library/Caches/com.xmasdong.photoview",
    "~/Library/Caches/Flipic",
    "~/Library/Preferences/com.xmasdong.photoview.plist",
  ]
end
