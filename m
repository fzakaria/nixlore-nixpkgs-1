From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-configtool: allow building with qt6
Date: Fri, 01 Mar 2024 10:36:11 +0000
Message-ID: <292519.patch.c4d8830241f5@nixpkgs.nixlore.dev>
In-Reply-To: <292519@nixpkgs.nixlore.dev>
References: <292519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292519/commits/c4d8830241f54488dbb1c7394004da5cee7e49f9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../inputmethods/fcitx5/fcitx5-configtool.nix | 19 +++++++++++++++----
 pkgs/top-level/all-packages.nix               |  2 +-
 pkgs/top-level/qt6-packages.nix               |  8 ++++++++
 3 files changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix
index b726a3515508..bf44fed81108 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-configtool.nix
@@ -1,10 +1,14 @@
 { lib
-, mkDerivation
+, stdenv
 , fetchFromGitHub
 , cmake
+, pkg-config
 , extra-cmake-modules
 , fcitx5
 , fcitx5-qt
+, qtbase
+, qtsvg
+, wrapQtAppsHook
 , qtx11extras
 , qtquickcontrols2
 , kwidgetsaddons
@@ -14,12 +18,14 @@
 , xkeyboardconfig
 , libxkbfile
 , libXdmcp
-, plasma5Packages
+, kiconthemes
 , plasma-framework
 , kcmSupport ? true
 }:
 
-mkDerivation rec {
+let
+  isQt6 = lib.versions.major qtbase.version == "6";
+in stdenv.mkDerivation rec {
   pname = "fcitx5-configtool";
   version = "5.1.3";
 
@@ -31,17 +37,22 @@ mkDerivation rec {
   };
 
   cmakeFlags = [
+    (lib.cmakeBool "USE_QT6" isQt6)
     "-DKDE_INSTALL_USE_QT_SYS_PATHS=ON"
   ];
 
   nativeBuildInputs = [
     cmake
+    pkg-config
     extra-cmake-modules
+    wrapQtAppsHook
   ];
 
   buildInputs = [
     fcitx5
     fcitx5-qt
+    qtbase
+    qtsvg
     qtx11extras
     qtquickcontrols2
     kirigami2
@@ -52,7 +63,7 @@ mkDerivation rec {
   ] ++ lib.optionals kcmSupport [
     kdeclarative
     kwidgetsaddons
-    plasma5Packages.kiconthemes
+    kiconthemes
     plasma-framework
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ece348a9304..d14f40ed601a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24410,7 +24410,7 @@ with pkgs;
   qt6 = recurseIntoAttrs (callPackage ../development/libraries/qt-6 { });
 
   qt6Packages = recurseIntoAttrs (import ./qt6-packages.nix {
-    inherit lib __splicedPackages makeScopeWithSplicing' generateSplicesForMkScope pkgsHostTarget;
+    inherit lib __splicedPackages makeScopeWithSplicing' generateSplicesForMkScope pkgsHostTarget kdePackages;
     stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
   });
 
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 68f73dad7634..ac706e6c580b 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -10,6 +10,7 @@
 , generateSplicesForMkScope
 , stdenv
 , pkgsHostTarget
+, kdePackages
 }:
 
 let
@@ -33,6 +34,13 @@ makeScopeWithSplicing' {
   appstream-qt = callPackage ../development/libraries/appstream/qt.nix { };
 
   fcitx5-qt = callPackage ../tools/inputmethods/fcitx5/fcitx5-qt.nix { };
+  fcitx5-configtool = kdePackages.callPackage ../tools/inputmethods/fcitx5/fcitx5-configtool.nix {
+    # Adjust for Qt5 -> Qt6 renames
+    kirigami2 = kdePackages.kirigami;
+    plasma-framework = kdePackages.libplasma;
+    qtquickcontrols2 = null;
+    qtx11extras = null;
+  };
 
   kdsoap = callPackage ../development/libraries/kdsoap { };
 
