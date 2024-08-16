From: "macronova" <trivial@invariantspace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] Use nixfmt
Date: Fri, 16 Aug 2024 00:53:55 +0000
Message-ID: <334984.patch.b6a32aa70666@nixpkgs.nixlore.dev>
In-Reply-To: <334984@nixpkgs.nixlore.dev>
References: <334984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334984/commits/b6a32aa7066699d5c944334012e12e0d5aa7b6ec
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wallpaper-engine-plugin/default.nix       | 43 +++++--------------
 1 file changed, 11 insertions(+), 32 deletions(-)

diff --git a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
index 663624b51dfb..621a0109d809 100644
--- a/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
+++ b/pkgs/kde/third-party/wallpaper-engine-plugin/default.nix
@@ -1,20 +1,6 @@
-{
-  extra-cmake-modules,
-  fetchFromGitHub,
-  kpackage,
-  libplasma,
-  lib,
-  lz4,
-  mkKdeDerivation,
-  mpv,
-  pkg-config,
-  python3,
-  qtbase,
-  qtmultimedia,
-  qtwebchannel,
-  qtwebengine,
-  qtwebsockets,
-}:
+{ extra-cmake-modules, fetchFromGitHub, kpackage, libplasma, lib, lz4
+, mkKdeDerivation, mpv, pkg-config, python3, qtbase, qtmultimedia, qtwebchannel
+, qtwebengine, qtwebsockets, }:
 mkKdeDerivation {
   pname = "wallpaper-engine-kde-plugin";
   version = "0.5.5-unstable-2024-11-03";
@@ -27,19 +13,11 @@ mkKdeDerivation {
     fetchSubmodules = true;
   };
 
-  patches = [./nix-plugin.patch];
+  patches = [ ./nix-plugin.patch ];
 
-  extraNativeBuildInputs = [
-    kpackage
-    pkg-config
-  ];
+  extraNativeBuildInputs = [ kpackage pkg-config ];
 
-  extraBuildInputs = [
-    extra-cmake-modules
-    libplasma
-    lz4
-    mpv
-  ];
+  extraBuildInputs = [ extra-cmake-modules libplasma lz4 mpv ];
 
   extraCmakeFlags = [
     (lib.cmakeFeature "QML_LIB" (lib.makeSearchPathOutput "out" "lib/qt-6/qml" [
@@ -51,19 +29,20 @@ mkKdeDerivation {
     (lib.cmakeFeature "Qt6_DIR" "${qtbase}/lib/cmake/Qt6")
   ];
 
-  postInstall = let
-    py3-ws = python3.withPackages (ps: with ps; [websockets]);
+  postInstall = let py3-ws = python3.withPackages (ps: with ps; [ websockets ]);
   in ''
     cd $out/share/plasma/wallpapers/com.github.catsout.wallpaperEngineKde
     chmod +x ./contents/pyext.py
     PATH=${py3-ws}/bin:$PATH patchShebangs --build ./contents/pyext.py
-    substituteInPlace ./contents/ui/Pyext.qml --replace-fail NIX_STORE_PACKAGE_PATH ${placeholder "out"}
+    substituteInPlace ./contents/ui/Pyext.qml --replace-fail NIX_STORE_PACKAGE_PATH ${
+      placeholder "out"
+    }
   '';
 
   meta = with lib; {
     description = "KDE wallpaper plugin integrating Wallpaper Engine";
     homepage = "https://github.com/catsout/wallpaper-engine-kde-plugin";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [macronova];
+    maintainers = with maintainers; [ macronova ];
   };
 }
