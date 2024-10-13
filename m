From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] {libopenshot,libopenshot-audio}: change Darwin inputs
Date: Sun, 13 Oct 2024 13:32:58 +0000
Message-ID: <348263.patch.8394785e729d@nixpkgs.nixlore.dev>
In-Reply-To: <348263@nixpkgs.nixlore.dev>
References: <348263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348263/commits/8394785e729d5067683274bb70bf7ed518983bb0
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libopenshot-audio/default.nix          |  8 ++++----
 pkgs/development/libraries/libopenshot/default.nix   | 12 ++++++++----
 pkgs/top-level/qt5-packages.nix                      |  9 ++-------
 3 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/libopenshot-audio/default.nix b/pkgs/development/libraries/libopenshot-audio/default.nix
index 2d8cec21b189..070306638f2e 100644
--- a/pkgs/development/libraries/libopenshot-audio/default.nix
+++ b/pkgs/development/libraries/libopenshot-audio/default.nix
@@ -12,12 +12,12 @@
 , libXrandr
 , pkg-config
 , zlib
-, Accelerate
-, AGL
-, Cocoa
-, Foundation
+, darwin
 }:
 
+let
+  inherit (darwin.apple_sdk.frameworks) Accelerate AGL Cocoa Foundation;
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libopenshot-audio";
   version = "0.3.3";
diff --git a/pkgs/development/libraries/libopenshot/default.nix b/pkgs/development/libraries/libopenshot/default.nix
index 231b0cd109aa..2f69713dabb6 100644
--- a/pkgs/development/libraries/libopenshot/default.nix
+++ b/pkgs/development/libraries/libopenshot/default.nix
@@ -11,14 +11,18 @@
 , libopenshot-audio
 , llvmPackages
 , pkg-config
-, python3
+, python311Packages
 , qtbase
 , qtmultimedia
 , swig
 , zeromq
+, overrideSDK
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  inherit (if stdenv.hostPlatform.isDarwin then overrideSDK stdenv "11.0" else stdenv) mkDerivation;
+in
+mkDerivation (finalAttrs: {
   pname = "libopenshot";
   version = "0.3.3";
 
@@ -47,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     imagemagick
     jsoncpp
     libopenshot-audio
-    python3
+    python311Packages.python
     qtbase
     qtmultimedia
     zeromq
@@ -65,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_RUBY" false)
-    (lib.cmakeOptionType "filepath" "PYTHON_MODULE_PATH" python3.sitePackages)
+    (lib.cmakeOptionType "filepath" "PYTHON_MODULE_PATH" python311Packages.python.sitePackages)
   ];
 
   passthru = {
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index d5d6c87f9b47..71ca396c8481 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -153,16 +153,11 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
 
   liblastfm = callPackage ../development/libraries/liblastfm { };
 
-  libopenshot = callPackage ../development/libraries/libopenshot {
-    stdenv = if pkgs.stdenv.hostPlatform.isDarwin then pkgs.overrideSDK pkgs.stdenv "11.0" else pkgs.stdenv;
-    python3 = pkgs.python311;
-  };
+  libopenshot = callPackage ../development/libraries/libopenshot { };
 
   packagekit-qt = callPackage ../tools/package-management/packagekit/qt.nix { };
 
-  libopenshot-audio = callPackage ../development/libraries/libopenshot-audio {
-    inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate AGL Cocoa Foundation;
-  };
+  libopenshot-audio = callPackage ../development/libraries/libopenshot-audio { };
 
   libqglviewer = callPackage ../development/libraries/libqglviewer {
     inherit (pkgs.darwin.apple_sdk.frameworks) AGL;
