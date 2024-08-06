From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] Revert "ladybird: fix compilation by adding no longer propagated libraries"
Date: Tue, 06 Aug 2024 17:00:37 +0000
Message-ID: <332764.patch.e92efd8a53ba@nixpkgs.nixlore.dev>
In-Reply-To: <332764@nixpkgs.nixlore.dev>
References: <332764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332764/commits/e92efd8a53ba44743aa2c4af4fa0ba650093f1bf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 757c9420fdc15f63313c89e059e68d9dfe5c7c80.
---
 .../applications/networking/browsers/ladybird/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index 033b20dca5ad..e6067f1da4aa 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -8,13 +8,10 @@
 , unicode-emoji
 , unicode-character-database
 , cmake
-, dav1d
 , ninja
 , pkg-config
-, libaom
 , libavif
 , libxcrypt
-, libyuv
 , python3
 , qt6Packages
 , woff2
@@ -121,12 +118,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = with qt6Packages; [
-    dav1d
     ffmpeg
-    libaom
     libavif
     libxcrypt
-    libyuv
     qtbase
     qtmultimedia
     skia
@@ -159,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # Only Ladybird and WebContent need wrapped, if Qt is enabled.
-  # On linux we end up wrapping some non-Qt apps, like headless-browser.
+  # On linux we end up wraping some non-Qt apps, like headless-browser.
   dontWrapQtApps = stdenv.isDarwin;
 
   passthru.tests = {
