From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightburn: 1.7.04 -> 1.7.06
Date: Sat, 01 Feb 2025 04:31:08 +0000
Message-ID: <378441.patch.d6074b2711f6@nixpkgs.nixlore.dev>
In-Reply-To: <378441@nixpkgs.nixlore.dev>
References: <378441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378441/commits/d6074b2711f60f34e6278a5fcabda437dbe74b8c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/lightburn/default.nix            | 33 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/graphics/lightburn/default.nix b/pkgs/applications/graphics/lightburn/default.nix
index 51c5e58b2116..b05b2f90d505 100644
--- a/pkgs/applications/graphics/lightburn/default.nix
+++ b/pkgs/applications/graphics/lightburn/default.nix
@@ -6,42 +6,49 @@
   nss,
   nspr,
   libusb1,
-  qtbase,
-  qtmultimedia,
-  qtserialport,
   cups,
   autoPatchelfHook,
   libgpg-error,
   e2fsprogs,
   makeDesktopItem,
   copyDesktopItems,
+  xorg,
+  libGL,
+  alsa-lib,
+  freetype,
+  fontconfig,
+  makeWrapper,
 }:
 
 stdenv.mkDerivation rec {
   pname = "lightburn";
-  version = "1.7.04";
+  version = "1.7.06";
 
   src = fetchurl {
     url = "https://release.lightburnsoftware.com/LightBurn/Release/LightBurn-v${version}/LightBurn-Linux64-v${version}.7z";
-    hash = "sha256-zO6lQTlBARHmYIdq/xHwFg+6FLbkAIAWAG30Tpw8Z4c=";
+    hash = "sha256-vvei+hfTfWAoLWjf7joMjaW7aL2RZg134M4XT6iW2tY=";
   };
 
   nativeBuildInputs = [
     p7zip
     autoPatchelfHook
     copyDesktopItems
+    makeWrapper
   ];
 
   buildInputs = [
     nss
     nspr
     libusb1
-    qtbase
-    qtmultimedia
-    qtserialport
     cups
     libgpg-error
     e2fsprogs
+    xorg.libX11
+    xorg.libxcb
+    libGL
+    alsa-lib
+    freetype
+    fontconfig
   ];
 
   unpackPhase = ''
@@ -61,15 +68,19 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/app
+    mkdir -p $out/app
     cp -ar LightBurn $out/app/lightburn
-    ln -s $out/app/lightburn/AppRun $out/bin/lightburn
     install -Dm644 $out/app/lightburn/LightBurn.png $out/share/pixmaps/lightburn.png
 
     runHook postInstall
   '';
 
-  dontWrapQtApps = true;
+  postFixup = ''
+    mkdir $out/bin
+    makeWrapper $out/app/lightburn/AppRun $out/bin/lightburn \
+      --unset QT_PLUGIN_PATH \
+      --unset QML2_IMPORT_PATH
+  '';
 
   meta = {
     description = "Layout, editing, and control software for your laser cutter";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb3618d837a1..31387602ded2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14210,7 +14210,7 @@ with pkgs;
 
   ledger-web = callPackage ../applications/office/ledger-web { };
 
-  lightburn = libsForQt5.callPackage ../applications/graphics/lightburn { };
+  lightburn = callPackage ../applications/graphics/lightburn { };
 
   lighthouse-steamvr = callPackage ../tools/misc/lighthouse-steamvr {
     inherit (darwin.apple_sdk.frameworks) AppKit;
