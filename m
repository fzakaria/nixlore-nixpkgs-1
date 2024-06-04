From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/34] ytdownloader: disable updates
Date: Tue, 04 Jun 2024 14:12:32 +0000
Message-ID: <317202.patch.ed75226cdf67@nixpkgs.nixlore.dev>
In-Reply-To: <317202@nixpkgs.nixlore.dev>
References: <317202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317202/commits/ed75226cdf67037dec1060e97f75e2bcbbd6ca0f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytdownloader/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/yt/ytdownloader/package.nix b/pkgs/by-name/yt/ytdownloader/package.nix
index fc419cccc318..fdf08b1fa2d9 100644
--- a/pkgs/by-name/yt/ytdownloader/package.nix
+++ b/pkgs/by-name/yt/ytdownloader/package.nix
@@ -49,6 +49,9 @@ buildNpmPackage rec {
       --replace-fail $\{__dirname}/../ffmpeg '${lib.getExe ffmpeg}' \
       --replace-fail 'path.join(os.homedir(), ".ytDownloader", "ytdlp")' '`${lib.getExe yt-dlp}`' \
       --replace-fail '!!localStorage.getItem("fullYtdlpBinPresent")' 'true'
+    # Disable auto-updates
+    substituteInPlace src/preferences.js \
+      --replace-warn 'const autoUpdateDisabled = getId("autoUpdateDisabled");' 'const autoUpdateDisabled = "true";'
   '';
 
   postInstall = ''
