From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/74] qgroundcontrol: add px4-gpsdrivers and switch cmakeFlags to lib.cmakeFeature/cmakeBool
Date: Fri, 30 May 2025 06:59:24 +0000
Message-ID: <412266.patch.2d8103f65026@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/2d8103f65026889094000f3afe5053fbee008307
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wires up the px4-gpsdrivers nixpkgs package via the same perl-based
CPMAddPackage-call rewriting already used for ulog_cpp, and converts
cmakeFlags from raw "-DFOO=ON" strings to lib.cmakeBool/lib.cmakeFeature.
---
 pkgs/by-name/qg/qgroundcontrol/package.nix | 29 +++++++++++++++-------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index 07cf80c9f9e3..2191ae25f458 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -12,11 +12,11 @@
   wayland,
   pkg-config,
   nix-update-script,
+  px4-gpsdrivers,
+  perl,
   qt6,
 }:
 
-# TODO:
-#  * Upstream patch
 stdenv.mkDerivation (finalAttrs: {
   pname = "qgroundcontrol";
   version = "5.1.5";
@@ -30,19 +30,25 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    ./disable-bad-message.patch
+    ./disable-bad-message.patch # TODO: Upstream
   ];
 
   # Unvendor CPM
   postPatch = ''
     rm cmake/modules/CPM.cmake
     ln -s ${cpm-cmake}/share/cpm/CPM.cmake cmake/modules/CPM.cmake
+
+    # Replace CPM finds with find_packages
+    # TODO: Find a way to make this substitution that *doesn't* require bringing in perl
+    perl -0777 -i.original -pe 's|CPMAddPackage\([^)]*ulog_cpp[^)]*\)|find_package(ulog_cpp REQUIRED)|' src/AnalyzeView/CMakeLists.txt
+    perl -0777 -i.original -pe 's|CPMAddPackage\([^)]*px4-gpsdrivers[^)]*\)|find_package(px4-gpsdrivers REQUIRED)|' src/GPS/CMakeLists.txt
   '';
 
   nativeBuildInputs = [
     cmake
     ninja
     pkg-config
+    perl # TODO: Used for temporary patching
   ] ++ (with qt6; [
     qttools
     wrapQtAppsHook
@@ -70,20 +76,25 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    geographiclib
+    geographiclib # TODO: Investigate why this does not require a patch to the CPMAddPackage
     ulog-cpp
+    px4-gpsdrivers
   ] ++ finalAttrs.gstInputs ++ finalAttrs.propagatedBuildInputs;
 
   cmakeFlags = [
-    "-DQGC_BUILD_STABLE=ON"
+    # TODO: This needs rationale.
+    (lib.cmakeBool "QGC_BUILD_STABLE" true)
     # Override maximum version to always accept the packaged qr6
-    "-DQGC_QT_MAXIMUM_VERSION=${qt6.qtbase.version}"
+    # TODO: Confirm this is still the case
+    (lib.cmakeFeature "QGC_QT_MAXIMUM_VERSION" qt6.qtbase.version)
     # Default install tries to copy Qt files into package
-    "-DQGC_DISABLE_BUILD_SETUP=ON"
+    # TODO: Confirm this is still the case
+    (lib.cmakeBool "QGC_DISABLE_BUILD_SETUP" true)
     # Disables an /etc/group check that has false positives on nixos
-    "-DQGC_DISABLE_ETC_GROUP_CHECKS=ON"
+    (lib.cmakeBool "QGC_DISABLE_ETC_GROUP_CHECKS" true)
     # Tries to download x86_64-only prebuilt binaries
-    "-DDISABLE_AIRMAP=ON"
+    # TODO: Confirm this is still the case
+    (lib.cmakeBool "DISABLE_AIRMAP" true)
   ];
 
   installPhase = ''
