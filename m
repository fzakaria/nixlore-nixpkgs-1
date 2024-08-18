From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cmake: setup-hook.sh: split out source-independent cmakeDefaultFlags
Date: Sun, 18 Aug 2024 21:34:58 +0000
Message-ID: <335682.patch.fefeb960682a@nixpkgs.nixlore.dev>
In-Reply-To: <335682@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682/commits/fefeb960682a862b4e4ecaf937c7709148d60ef8
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/setup-hook.sh | 133 ++++++++++++++--------------
 1 file changed, 66 insertions(+), 67 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
index ec796ca0abf2..848ec46cd9b1 100755
--- a/pkgs/by-name/cm/cmake/setup-hook.sh
+++ b/pkgs/by-name/cm/cmake/setup-hook.sh
@@ -34,6 +34,72 @@ parseShareDocName() {
     echo "$shareDocName"
 }
 
+declare -a cmakeDefaultFlags
+cmakeDefaultFlags=(
+    # We should set the proper `CMAKE_SYSTEM_NAME`.
+    # http://www.cmake.org/Wiki/CMake_Cross_Compiling
+    #
+    # Unfortunately cmake seems to expect absolute paths for ar, ranlib, and
+    # strip. Otherwise they are taken to be relative to the source root of the
+    # package being built.
+    "-DCMAKE_CXX_COMPILER=$CXX"
+    "-DCMAKE_C_COMPILER=$CC"
+    "-DCMAKE_AR=$(command -v $AR)"
+    "-DCMAKE_RANLIB=$(command -v $RANLIB)"
+    "-DCMAKE_STRIP=$(command -v $STRIP)"
+
+    # on macOS we want to prefer Unix-style headers to Frameworks
+    # because we usually do not package the framework
+    "-DCMAKE_FIND_FRAMEWORK=LAST"
+
+    # correctly detect our clang compiler
+    "-DCMAKE_POLICY_DEFAULT_CMP0025=NEW"
+
+    # This installs shared libraries with a fully-specified install
+    # name. By default, cmake installs shared libraries with just the
+    # basename as the install name, which means that, on Darwin, they
+    # can only be found by an executable at runtime if the shared
+    # libraries are in a system path or in the same directory as the
+    # executable. This flag makes the shared library accessible from its
+    # nix/store directory.
+    "-DCMAKE_INSTALL_NAME_DIR=${!outputLib}/lib"
+
+    # This ensures correct paths with multiple output derivations
+    # It requires the project to use variables from GNUInstallDirs module
+    # https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html
+    "-DCMAKE_INSTALL_BINDIR=${!outputBin}/bin"
+    "-DCMAKE_INSTALL_SBINDIR=${!outputBin}/sbin"
+    "-DCMAKE_INSTALL_INCLUDEDIR=${!outputInclude}/include"
+    "-DCMAKE_INSTALL_MANDIR=${!outputMan}/share/man"
+    "-DCMAKE_INSTALL_INFODIR=${!outputInfo}/share/info"
+    "-DCMAKE_INSTALL_LIBDIR=${!outputLib}/lib"
+    "-DCMAKE_INSTALL_LIBEXECDIR=${!outputLib}/libexec"
+    "-DCMAKE_INSTALL_LOCALEDIR=${!outputLib}/share/locale"
+
+    # Always build Release, to ensure optimisation flags
+    "-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release}"
+
+    # Disable user package registry to avoid potential side effects
+    # and unecessary attempts to access non-existent home folder
+    # https://cmake.org/cmake/help/latest/manual/cmake-packages.7.html#disabling-the-package-registry
+    "-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON"
+    "-DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF"
+    "-DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF"
+)
+
+if [ -z "${dontAddPrefix-}" ]; then
+    cmakeDefaultFlags+=("-DCMAKE_INSTALL_PREFIX=$prefix")
+fi
+
+# Don’t build tests when doCheck = false
+if [ -z "${doCheck-}" ]; then
+    cmakeDefaultFlags+=("-DBUILD_TESTING=OFF")
+fi
+
+if [ "${buildPhase-}" = ninjaBuildPhase ]; then
+    cmakeDefaultFlags+=("-GNinja")
+fi
+
 cmakeConfigurePhase() {
     runHook preConfigure
 
@@ -57,73 +123,6 @@ cmakeConfigurePhase() {
         : ${cmakeDir:=.}
     fi
 
-    declare -ga cmakeDefaultFlags=()
-
-    cmakeDefaultFlags+=(
-        # We should set the proper `CMAKE_SYSTEM_NAME`.
-        # http://www.cmake.org/Wiki/CMake_Cross_Compiling
-        #
-        # Unfortunately cmake seems to expect absolute paths for ar, ranlib, and
-        # strip. Otherwise they are taken to be relative to the source root of the
-        # package being built.
-        "-DCMAKE_CXX_COMPILER=$CXX"
-        "-DCMAKE_C_COMPILER=$CC"
-        "-DCMAKE_AR=$(command -v $AR)"
-        "-DCMAKE_RANLIB=$(command -v $RANLIB)"
-        "-DCMAKE_STRIP=$(command -v $STRIP)"
-
-        # on macOS we want to prefer Unix-style headers to Frameworks
-        # because we usually do not package the framework
-        "-DCMAKE_FIND_FRAMEWORK=LAST"
-
-        # correctly detect our clang compiler
-        "-DCMAKE_POLICY_DEFAULT_CMP0025=NEW"
-
-        # This installs shared libraries with a fully-specified install
-        # name. By default, cmake installs shared libraries with just the
-        # basename as the install name, which means that, on Darwin, they
-        # can only be found by an executable at runtime if the shared
-        # libraries are in a system path or in the same directory as the
-        # executable. This flag makes the shared library accessible from its
-        # nix/store directory.
-        "-DCMAKE_INSTALL_NAME_DIR=${!outputLib}/lib"
-
-        # This ensures correct paths with multiple output derivations
-        # It requires the project to use variables from GNUInstallDirs module
-        # https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html
-        "-DCMAKE_INSTALL_BINDIR=${!outputBin}/bin"
-        "-DCMAKE_INSTALL_SBINDIR=${!outputBin}/sbin"
-        "-DCMAKE_INSTALL_INCLUDEDIR=${!outputInclude}/include"
-        "-DCMAKE_INSTALL_MANDIR=${!outputMan}/share/man"
-        "-DCMAKE_INSTALL_INFODIR=${!outputInfo}/share/info"
-        "-DCMAKE_INSTALL_LIBDIR=${!outputLib}/lib"
-        "-DCMAKE_INSTALL_LIBEXECDIR=${!outputLib}/libexec"
-        "-DCMAKE_INSTALL_LOCALEDIR=${!outputLib}/share/locale"
-
-        # Always build Release, to ensure optimisation flags
-        "-DCMAKE_BUILD_TYPE=${cmakeBuildType:-Release}"
-
-        # Disable user package registry to avoid potential side effects
-        # and unecessary attempts to access non-existent home folder
-        # https://cmake.org/cmake/help/latest/manual/cmake-packages.7.html#disabling-the-package-registry
-        "-DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON"
-        "-DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF"
-        "-DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF"
-    )
-
-    if [ -z "${dontAddPrefix-}" ]; then
-        cmakeDefaultFlags+=("-DCMAKE_INSTALL_PREFIX=$prefix")
-    fi
-
-    # Don’t build tests when doCheck = false
-    if [ -z "${doCheck-}" ]; then
-        cmakeDefaultFlags+=("-DBUILD_TESTING=OFF")
-    fi
-
-    if [ "${buildPhase-}" = ninjaBuildPhase ]; then
-        cmakeDefaultFlags+=("-GNinja")
-    fi
-
     if [[ -z "${shareDocName-}" ]]; then
         local shareDocName=$(parseShareDocName)
     fi
