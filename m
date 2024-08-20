From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] pixelflasher: fix crash using gtk3 wrapper
Date: Tue, 20 Aug 2024 23:06:29 +0000
Message-ID: <336191.patch.b689f06ea6d1@nixpkgs.nixlore.dev>
In-Reply-To: <336191@nixpkgs.nixlore.dev>
References: <336191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336191/commits/b689f06ea6d1f85bac6f00593f0a3fb168e07e3e
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents a crash when using the file
selector.
---
 pkgs/by-name/pi/pixelflasher/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index 6ea5b61f0911..72db01f1af16 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -4,11 +4,11 @@
   fetchFromGitHub,
   lib,
   makeDesktopItem,
-  makeWrapper,
   nix-update-script,
   python311,
   stdenv,
   substituteAll,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5LKvLb7QiHZl80+T3+IcuhLyySkVQJl4E6ItJ8Cmdsw=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ wrapGAppsHook3 ];
 
   buildInputs = with python311.pkgs; [
     android-tools
@@ -60,14 +60,14 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     install -D dist/PixelFlasher $out/bin/pixelflasher
     install -D images/icon-dark-256.png $out/share/pixmaps/pixelflasher.png
-
     ln -s ${finalAttrs.desktopItem}/share/applications $out/share/
   '';
 
-  fixupPhase = ''
-    wrapProgram $out/bin/pixelflasher \
-      --set REQUESTS_CA_BUNDLE "${cacert}/etc/ssl/certs/ca-bundle.crt" \
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set REQUESTS_CA_BUNDLE "${cacert}/etc/ssl/certs/ca-bundle.crt"
       --set PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION python
+    )
   '';
 
   desktopItem = makeDesktopItem {
