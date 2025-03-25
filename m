From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightburn: Migrate to by-name
Date: Tue, 25 Mar 2025 00:43:49 +0000
Message-ID: <392922.patch.c8f80813975c@nixpkgs.nixlore.dev>
In-Reply-To: <392922@nixpkgs.nixlore.dev>
References: <392922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392922/commits/c8f80813975cc1f02c4704e4858a81d02903e88a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove redundant entry
---
 .../graphics/lightburn/default.nix            | 94 -------------------
 pkgs/by-name/li/lightburn/package.nix         | 94 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 94 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/applications/graphics/lightburn/default.nix
 create mode 100644 pkgs/by-name/li/lightburn/package.nix

diff --git a/pkgs/applications/graphics/lightburn/default.nix b/pkgs/applications/graphics/lightburn/default.nix
deleted file mode 100644
index 95ce9327b1fb..000000000000
--- a/pkgs/applications/graphics/lightburn/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  p7zip,
-  nss,
-  nspr,
-  libusb1,
-  cups,
-  autoPatchelfHook,
-  libgpg-error,
-  e2fsprogs,
-  makeDesktopItem,
-  copyDesktopItems,
-  xorg,
-  libGL,
-  alsa-lib,
-  freetype,
-  fontconfig,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lightburn";
-  version = "1.7.07";
-
-  src = fetchurl {
-    url = "https://release.lightburnsoftware.com/LightBurn/Release/LightBurn-v${version}/LightBurn-Linux64-v${version}.7z";
-    hash = "sha256-MFv+y1GVoio4ok7negpX4ABaya7Z+s8zqM85YhOFxVo=";
-  };
-
-  nativeBuildInputs = [
-    p7zip
-    autoPatchelfHook
-    copyDesktopItems
-    makeWrapper
-  ];
-
-  buildInputs = [
-    nss
-    nspr
-    libusb1
-    cups
-    libgpg-error
-    e2fsprogs
-    xorg.libX11
-    xorg.libxcb
-    libGL
-    alsa-lib
-    freetype
-    fontconfig
-  ];
-
-  unpackPhase = ''
-    7z x $src
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "lightburn";
-      exec = "lightburn";
-      icon = "lightburn";
-      genericName = "LightBurn";
-      desktopName = "LightBurn";
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/opt
-    cp -ar LightBurn $out/opt/lightburn
-    install -Dm644 $out/opt/lightburn/LightBurn.png $out/share/pixmaps/lightburn.png
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    mkdir $out/bin
-    makeWrapper $out/opt/lightburn/AppRun $out/bin/lightburn \
-      --unset QT_PLUGIN_PATH \
-      --unset QML2_IMPORT_PATH
-  '';
-
-  meta = {
-    description = "Layout, editing, and control software for your laser cutter";
-    homepage = "https://lightburnsoftware.com";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ q3k ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "lightburn";
-  };
-}
diff --git a/pkgs/by-name/li/lightburn/package.nix b/pkgs/by-name/li/lightburn/package.nix
new file mode 100644
index 000000000000..95ce9327b1fb
--- /dev/null
+++ b/pkgs/by-name/li/lightburn/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  p7zip,
+  nss,
+  nspr,
+  libusb1,
+  cups,
+  autoPatchelfHook,
+  libgpg-error,
+  e2fsprogs,
+  makeDesktopItem,
+  copyDesktopItems,
+  xorg,
+  libGL,
+  alsa-lib,
+  freetype,
+  fontconfig,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "lightburn";
+  version = "1.7.07";
+
+  src = fetchurl {
+    url = "https://release.lightburnsoftware.com/LightBurn/Release/LightBurn-v${version}/LightBurn-Linux64-v${version}.7z";
+    hash = "sha256-MFv+y1GVoio4ok7negpX4ABaya7Z+s8zqM85YhOFxVo=";
+  };
+
+  nativeBuildInputs = [
+    p7zip
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildInputs = [
+    nss
+    nspr
+    libusb1
+    cups
+    libgpg-error
+    e2fsprogs
+    xorg.libX11
+    xorg.libxcb
+    libGL
+    alsa-lib
+    freetype
+    fontconfig
+  ];
+
+  unpackPhase = ''
+    7z x $src
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "lightburn";
+      exec = "lightburn";
+      icon = "lightburn";
+      genericName = "LightBurn";
+      desktopName = "LightBurn";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt
+    cp -ar LightBurn $out/opt/lightburn
+    install -Dm644 $out/opt/lightburn/LightBurn.png $out/share/pixmaps/lightburn.png
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    mkdir $out/bin
+    makeWrapper $out/opt/lightburn/AppRun $out/bin/lightburn \
+      --unset QT_PLUGIN_PATH \
+      --unset QML2_IMPORT_PATH
+  '';
+
+  meta = {
+    description = "Layout, editing, and control software for your laser cutter";
+    homepage = "https://lightburnsoftware.com";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ q3k ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "lightburn";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bed93f186b43..415917344bc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14027,8 +14027,6 @@ with pkgs;
 
   ledger-web = callPackage ../applications/office/ledger-web { };
 
-  lightburn = callPackage ../applications/graphics/lightburn { };
-
   lighthouse-steamvr = callPackage ../tools/misc/lighthouse-steamvr {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
