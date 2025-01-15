From: "Kilgarragh" <tomp.newbern@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] dm-media-conveter: added desktop item
Date: Wed, 15 Jan 2025 03:03:10 +0000
Message-ID: <373921.patch.a2c33c52f199@nixpkgs.nixlore.dev>
In-Reply-To: <373921@nixpkgs.nixlore.dev>
References: <373921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373921/commits/a2c33c52f1997996717a8b5688c0eb397d10e79c
X-GitHub-Login: Kilgarragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/dm/dm-media-converter/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/dm/dm-media-converter/package.nix b/pkgs/by-name/dm/dm-media-converter/package.nix
index 6b6720dbee84..3c7ddf740f7f 100644
--- a/pkgs/by-name/dm/dm-media-converter/package.nix
+++ b/pkgs/by-name/dm/dm-media-converter/package.nix
@@ -5,6 +5,7 @@
   lib,
   libqt5pas,
   libX11,
+  makeDesktopItem,
   numactl,
   qtbase,
   stdenv,
@@ -41,8 +42,10 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     mkdir -p "$out"/bin/bin/x86_64-linux
+    mkdir -p "$out"/share/pixmaps
 
     mv dmMediaConverter "$out"/bin
+    mv dmMediaConverter_logo.png "$out"/share/pixmaps/dm-media-converter.png
 
     ln -s "${lib.getExe ffmpeg}" "$out"/bin/bin/x86_64-linux/ffmpeg
     ln -s "${lib.getExe ffmpeg}" "$out"/bin/bin/x86_64-linux/ffmpeg.mfx
@@ -51,6 +54,22 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "DM Media Converter";
+      desktopName = "DM Media Converter";
+      genericName = "DM Media Converter";
+      comment = "Cross-platform FFmpeg GUI supporting many common encoding options";
+      icon = "dm-media-converter";
+      exec = "dmMediaConverter";
+      type = "Application";
+      categories = [
+        "AudioVideo"
+        "Video"
+      ];
+    })
+  ];
+
   meta = with lib; {
     description = "Cross-platform FFmpeg GUI supporting many common encoding options";
     homepage = "https://sites.google.com/site/dmsimpleapps";
