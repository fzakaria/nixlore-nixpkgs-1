From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_031/100]_qt6Packages.*:_don=E2=80=99t_propagate_Darwin_v?= =?utf-8?q?ersion_inputs?=
Date: Thu, 07 Nov 2024 10:45:22 +0000
Message-ID: <354201.patch.ed28ebdbb4de@nixpkgs.nixlore.dev>
In-Reply-To: <354201@nixpkgs.nixlore.dev>
References: <354201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354201/commits/ed28ebdbb4de2cd110c7641716b140cd5522107b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/default.nix        | 14 ++++++--------
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 10 +++-------
 pkgs/development/libraries/qt-6/qtModule.nix       |  4 ++--
 3 files changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 7159bc6ae055..d306c3e430da 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -11,7 +11,6 @@
 , libglvnd
 , darwin
 , apple-sdk_15
-, apple-sdk_12
 , darwinMinVersionHook
 , buildPackages
 , python3
@@ -32,11 +31,10 @@ let
       });
 
       # Per <https://doc.qt.io/qt-6/macos.html#supported-versions>.
-      # This should reflect the lowest “Target Platform” and the
-      # highest “Build Environment”.
-      apple-sdk_qt = apple-sdk_15;
-      darwinDeploymentTargetDeps = [
-        apple-sdk_12
+      # This should reflect the highest “Build Environment” and the
+      # lowest “Target Platform”.
+      darwinVersionInputs = [
+        apple-sdk_15
         (darwinMinVersionHook "12.0")
       ];
     in
@@ -45,12 +43,12 @@ let
       inherit callPackage srcs;
 
       qtModule = callPackage ./qtModule.nix {
-        inherit apple-sdk_qt;
+        inherit darwinVersionInputs;
       };
 
       qtbase = callPackage ./modules/qtbase.nix {
         withGtk3 = !stdenv.hostPlatform.isMinGW;
-        inherit apple-sdk_qt darwinDeploymentTargetDeps;
+        inherit darwinVersionInputs;
         inherit (srcs.qtbase) src version;
         patches = [
           ./patches/0001-qtbase-qmake-always-use-libname-instead-of-absolute-.patch
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index fd164b5e76f8..9df79ccc89be 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -67,8 +67,7 @@
 , unixODBCDrivers
   # darwin
 , moveBuildTree
-, apple-sdk_qt
-, darwinDeploymentTargetDeps
+, darwinVersionInputs
 , xcbuild
   # mingw
 , pkgsBuildBuild
@@ -155,8 +154,7 @@ stdenv.mkDerivation rec {
     xorg.libXtst
     xorg.xcbutilcursor
     libepoxy
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin darwinDeploymentTargetDeps
-  ++ lib.optionals libGLSupported [
+  ] ++ lib.optionals libGLSupported [
     libGL
   ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
     vulkan-headers
@@ -167,9 +165,7 @@ stdenv.mkDerivation rec {
     at-spi2-core
   ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform libinput) [
     libinput
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_qt
-  ]
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin darwinVersionInputs
   ++ lib.optional withGtk3 gtk3
   ++ lib.optional (libmysqlclient != null && !stdenv.hostPlatform.isMinGW) libmysqlclient
   ++ lib.optional (postgresql != null && lib.meta.availableOn stdenv.hostPlatform postgresql) postgresql;
diff --git a/pkgs/development/libraries/qt-6/qtModule.nix b/pkgs/development/libraries/qt-6/qtModule.nix
index 610649497ba8..8b09c8cb19b8 100644
--- a/pkgs/development/libraries/qt-6/qtModule.nix
+++ b/pkgs/development/libraries/qt-6/qtModule.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, apple-sdk_qt
+, darwinVersionInputs
 , cmake
 , ninja
 , perl
@@ -22,7 +22,7 @@ stdenv.mkDerivation (args // {
 
   buildInputs =
     args.buildInputs or [ ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_qt ];
+    ++ lib.optionals stdenv.hostPlatform.isDarwin darwinVersionInputs;
   nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [ cmake ninja perl ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
   propagatedBuildInputs =
