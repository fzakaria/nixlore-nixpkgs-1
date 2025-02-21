From: "nayeko" <nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lightburn: fix qt version incompatibility
Date: Fri, 21 Feb 2025 12:01:31 +0000
Message-ID: <383906.patch.5633eca71a53@nixpkgs.nixlore.dev>
In-Reply-To: <383906@nixpkgs.nixlore.dev>
References: <383906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383906/commits/5633eca71a53f0e32ce07144c3d70c5ae40e466e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/lightburn/default.nix            | 33 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/graphics/lightburn/default.nix b/pkgs/applications/graphics/lightburn/default.nix
index 51c5e58b2116..1543de366423 100644
--- a/pkgs/applications/graphics/lightburn/default.nix
+++ b/pkgs/applications/graphics/lightburn/default.nix
@@ -6,15 +6,18 @@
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
@@ -30,18 +33,22 @@ stdenv.mkDerivation rec {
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
-    cp -ar LightBurn $out/app/lightburn
-    ln -s $out/app/lightburn/AppRun $out/bin/lightburn
-    install -Dm644 $out/app/lightburn/LightBurn.png $out/share/pixmaps/lightburn.png
+    mkdir -p $out/opt
+    cp -ar LightBurn $out/opt/lightburn
+    install -Dm644 $out/opt/lightburn/LightBurn.png $out/share/pixmaps/lightburn.png
 
     runHook postInstall
   '';
 
-  dontWrapQtApps = true;
+  postFixup = ''
+    mkdir $out/bin
+    makeWrapper $out/opt/lightburn/AppRun $out/bin/lightburn \
+      --unset QT_PLUGIN_PATH \
+      --unset QML2_IMPORT_PATH
+  '';
 
   meta = {
     description = "Layout, editing, and control software for your laser cutter";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af6e28b872d3..3e7f4a8b4316 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14152,7 +14152,7 @@ with pkgs;
 
   ledger-web = callPackage ../applications/office/ledger-web { };
 
-  lightburn = libsForQt5.callPackage ../applications/graphics/lightburn { };
+  lightburn = callPackage ../applications/graphics/lightburn { };
 
   lighthouse-steamvr = callPackage ../tools/misc/lighthouse-steamvr {
     inherit (darwin.apple_sdk.frameworks) AppKit;
