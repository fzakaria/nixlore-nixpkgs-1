From: "Michael Smith" <m@michaelsmith.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amiberry: create desktop file
Date: Thu, 26 Sep 2024 19:46:17 +0000
Message-ID: <344719.patch.c166eadb867b@nixpkgs.nixlore.dev>
In-Reply-To: <344719@nixpkgs.nixlore.dev>
References: <344719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344719/commits/c166eadb867be0fb362b993a433788967a83152f
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amiberry/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
index b265040446bb..82c9c2a8aac6 100644
--- a/pkgs/by-name/am/amiberry/package.nix
+++ b/pkgs/by-name/am/amiberry/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  copyDesktopItems,
   makeWrapper,
   flac,
   libmpeg2,
@@ -13,6 +14,7 @@
   SDL2,
   SDL2_image,
   SDL2_ttf,
+  makeDesktopItem,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    copyDesktopItems
     makeWrapper
   ];
 
@@ -61,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
     cp amiberry $out/bin/
     cp -r abr data $out/
+    install -Dm444 data/amiberry.png $out/share/icons/hicolor/256x256/apps/amiberry.png
     wrapProgram $out/bin/amiberry \
       --set-default AMIBERRY_DATA_DIR $out \
       --run 'AMIBERRY_HOME_DIR="$HOME/.amiberry"' \
@@ -80,6 +84,20 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "amiberry";
+      desktopName = "Amiberry";
+      exec = "amiberry";
+      comment = "Amiga emulator";
+      icon = "amiberry";
+      categories = [
+        "System"
+        "Emulator"
+      ];
+    })
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/BlitterStudio/amiberry";
     description = "Optimized Amiga emulator for Linux/macOS";
