From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cmake: setup-hook.sh: support __structuredAttrs
Date: Thu, 28 Mar 2024 01:25:56 +0000
Message-ID: <299622.patch.fb17a15f589c@nixpkgs.nixlore.dev>
In-Reply-To: <299622@nixpkgs.nixlore.dev>
References: <299622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299622/commits/fb17a15f589c78c6c7766bd85938ba988b06b2f3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix cmakeFlags when __structuredAttrs = true is specified.

Support specifying CMake -D flags through attributes cmakeDFlagAttrs and
cmakeDFlagAttrsEval.

Support specifying CMake backend through attribute cmakeBackend.
---
 pkgs/by-name/cm/cmake/setup-hook.sh | 69 +++++++++++++++++------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index b28ed42b6896..da22a387a72b 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -35,8 +35,17 @@ cmakeConfigurePhase() {
         : ${cmakeDir:=.}
     fi
 
+    declare -ga cmakeFlagsArray
+
+    if [[ -n "${__structuredAttrs-}" ]]; then
+      cmakeFlagsArray=("${cmakeFlags[@]}" "${cmakeFlagsArray[@]}")
+    else
+      # shellcheck disable=SC2206
+      cmakeFlagsArray=($cmakeFlags "${cmakeFlagsArray[@]}")
+    fi
+
     if [ -z "${dontAddPrefix-}" ]; then
-        cmakeFlags="-DCMAKE_INSTALL_PREFIX=$prefix $cmakeFlags"
+        cmakeFlagsArray=("-DCMAKE_INSTALL_PREFIX=$prefix" "${cmakeFlagsArray[@]}")
     fi
 
     # We should set the proper `CMAKE_SYSTEM_NAME`.
@@ -45,21 +54,21 @@ cmakeConfigurePhase() {
     # Unfortunately cmake seems to expect absolute paths for ar, ranlib, and
     # strip. Otherwise they are taken to be relative to the source root of the
     # package being built.
-    cmakeFlags="-DCMAKE_CXX_COMPILER=$CXX $cmakeFlags"
-    cmakeFlags="-DCMAKE_C_COMPILER=$CC $cmakeFlags"
-    cmakeFlags="-DCMAKE_AR=$(command -v $AR) $cmakeFlags"
-    cmakeFlags="-DCMAKE_RANLIB=$(command -v $RANLIB) $cmakeFlags"
-    cmakeFlags="-DCMAKE_STRIP=$(command -v $STRIP) $cmakeFlags"
+    cmakeFlagsArray=("-DCMAKE_CXX_COMPILER=$CXX" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_C_COMPILER=$CC" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_AR=$(command -v "$AR")" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_RANLIB=$(command -v "$RANLIB")" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_STRIP=$(command -v "$STRIP")" "${cmakeFlagsArray[@]}")
 
     # on macOS we want to prefer Unix-style headers to Frameworks
     # because we usually do not package the framework
-    cmakeFlags="-DCMAKE_FIND_FRAMEWORK=LAST $cmakeFlags"
+    cmakeFlagsArray=("-DCMAKE_FIND_FRAMEWORK=LAST" "${cmakeFlagsArray[@]}")
 
     # we never want to use the global macOS SDK
-    cmakeFlags="-DCMAKE_OSX_SYSROOT= $cmakeFlags"
+    cmakeFlagsArray=("-DCMAKE_OSX_SYSROOT=" "${cmakeFlagsArray[@]}")
 
     # correctly detect our clang compiler
-    cmakeFlags="-DCMAKE_POLICY_DEFAULT_CMP0025=NEW $cmakeFlags"
+    cmakeFlagsArray=("-DCMAKE_POLICY_DEFAULT_CMP0025=NEW" "${cmakeFlagsArray[@]}")
 
     # This installs shared libraries with a fully-specified install
     # name. By default, cmake installs shared libraries with just the
@@ -68,7 +77,7 @@ cmakeConfigurePhase() {
     # libraries are in a system path or in the same directory as the
     # executable. This flag makes the shared library accessible from its
     # nix/store directory.
-    cmakeFlags="-DCMAKE_INSTALL_NAME_DIR=${!outputLib}/lib $cmakeFlags"
+    cmakeFlagsArray=("-DCMAKE_INSTALL_NAME_DIR=${!outputLib}/lib" "${cmakeFlagsArray[@]}")
 
     # The docdir flag needs to include PROJECT_NAME as per GNU guidelines,
     # try to extract it from CMakeLists.txt.
@@ -91,39 +100,43 @@ cmakeConfigurePhase() {
     # This ensures correct paths with multiple output derivations
     # It requires the project to use variables from GNUInstallDirs module
     # https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html
-    cmakeFlags="-DCMAKE_INSTALL_BINDIR=${!outputBin}/bin $cmakeFlags"
-    cmakeFlags="-DCMAKE_INSTALL_SBINDIR=${!outputBin}/sbin $cmakeFlags"
-    cmakeFlags="-DCMAKE_INSTALL_INCLUDEDIR=${!outputInclude}/include $cmakeFlags"
-    cmakeFlags="-DCMAKE_INSTALL_OLDINCLUDEDIR=${!outputInclude}/include $cmakeFlags"
-    cmakeFlags="-DCMAKE_INSTALL_MANDIR=${!outputMan}/share/man $cmakeFlags"
-    cmakeFlags="-DCMAKE_INSTALL_INFODIR=${!outputInfo}/share/info $cmakeFlags"
-    cmakeFlags="-DCMAKE_INSTALL_DOCDIR=${!outputDoc}/share/doc/${shareDocName} $cmakeFlags"
-    cmakeFlags="-DCMAKE_INSTALL_LIBDIR=${!outputLib}/lib $cmakeFlags"
-    cmakeFlags="-DCMAKE_INSTALL_LIBEXECDIR=${!outputLib}/libexec $cmakeFlags"
-    cmakeFlags="-DCMAKE_INSTALL_LOCALEDIR=${!outputLib}/share/locale $cmakeFlags"
+    cmakeFlagsArray=("-DCMAKE_INSTALL_BINDIR=${!outputBin}/bin" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_INSTALL_SBINDIR=${!outputBin}/sbin" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_INSTALL_INCLUDEDIR=${!outputInclude}/include" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_INSTALL_OLDINCLUDEDIR=${!outputInclude}/include" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_INSTALL_MANDIR=${!outputMan}/share/man" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_INSTALL_INFODIR=${!outputInfo}/share/info" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_INSTALL_DOCDIR=${!outputDoc}/share/doc/${shareDocName}" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_INSTALL_LIBDIR=${!outputLib}/lib" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_INSTALL_LIBEXECDIR=${!outputLib}/libexec" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_INSTALL_LOCALEDIR=${!outputLib}/share/locale" "${cmakeFlagsArray[@]}")
 
     # Don’t build tests when doCheck = false
     if [ -z "${doCheck-}" ]; then
-        cmakeFlags="-DBUILD_TESTING=OFF $cmakeFlags"
+        cmakeFlagsArray=("-DBUILD_TESTING=OFF" "${cmakeFlagsArray[@]}")
     fi
 
     # Always build Release, to ensure optimisation flags
-    cmakeFlags="-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release} $cmakeFlags"
+    cmakeFlagsArray=("-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release}" "${cmakeFlagsArray[@]}")
 
     # Disable user package registry to avoid potential side effects
     # and unecessary attempts to access non-existent home folder
     # https://cmake.org/cmake/help/latest/manual/cmake-packages.7.html#disabling-the-package-registry
-    cmakeFlags="-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON $cmakeFlags"
-    cmakeFlags="-DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF $cmakeFlags"
-    cmakeFlags="-DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF $cmakeFlags"
+    cmakeFlagsArray=("-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF" "${cmakeFlagsArray[@]}")
+    cmakeFlagsArray=("-DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF" "${cmakeFlagsArray[@]}")
 
     if [ "${buildPhase-}" = ninjaBuildPhase ]; then
-        cmakeFlags="-GNinja $cmakeFlags"
+        : "${cmakeBackend:="Ninja"}"
+    fi
+
+    if [[ -n "${cmakeBackend-}" ]]; then
+        cmakeFlagsArray=("-G$cmakeBackend" "${cmakeFlagsArray[@]}")
     fi
 
-    echo "cmake flags: $cmakeFlags ${cmakeFlagsArray[@]}"
+    echoCmd "cmake flags" "${cmakeFlagsArray[@]}"
 
-    cmake "$cmakeDir" $cmakeFlags "${cmakeFlagsArray[@]}"
+    cmake "$cmakeDir" "${cmakeFlagsArray[@]}"
 
     if ! [[ -v enableParallelBuilding ]]; then
         enableParallelBuilding=1
