From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/26] qt5.qtbase: support substituting a cross-built qtbase dependency with a native-built one
Date: Mon, 13 Nov 2023 22:01:22 +0000
Message-ID: <267311.patch.0aabd1c6d9d5@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/0aabd1c6d9d5c8783f1ce02426688f1a996f6059
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this we need to dynamically detect cross compilation in qtbase-setup-hook.sh
and in mkspecs, and stop unconditionally using binary lndir in propagatedNativeBuildInputs.

For now qtbase substitution will work only in one (most used) direction, and in many cases
will additionally require to manually add a buildHost version of qtbase.qmake to
nativeBuildInputs of the package that depends on qtbase.
---
 .../0016-qtbase-cross-build-postFixup.patch   | 40 +++++++++++++++++++
 .../qt-5/hooks/fix-qt-module-paths.sh         | 11 ++++-
 .../libraries/qt-5/hooks/qtbase-setup-hook.sh | 16 +++++++-
 .../libraries/qt-5/modules/qtbase.nix         | 10 +++--
 4 files changed, 70 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0016-qtbase-cross-build-postFixup.patch

diff --git a/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0016-qtbase-cross-build-postFixup.patch b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0016-qtbase-cross-build-postFixup.patch
new file mode 100644
index 000000000000..465abaeaff3b
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/qtbase.patch.d/0016-qtbase-cross-build-postFixup.patch
@@ -0,0 +1,40 @@
+diff --git a/mkspecs/features/qt_build_config.prf b/mkspecs/features/qt_build_config.prf
+index 70d1e10611..ce8b9383eb 100644
+--- a/mkspecs/features/qt_build_config.prf
++++ b/mkspecs/features/qt_build_config.prf
+@@ -16,6 +16,12 @@
+     } else {
+         debug(1, "Loaded qmodule.pri from ($$QMAKE_QT_MODULE)")
+ 
++        # detect cross compilation status dynamically for the case of
++        # switching cross and natively built qtbase
++        _crossComp = $$(XQMAKESPEC)
++        isEmpty(_crossComp): CONFIG -= cross_compile
++        else: CONFIG += cross_compile
++
+         # Yeah, there are multiple pkg-config related varialbes and functions
+         # that are used throughout QT modules somewhat interchangeably.
+         # As we're now trying to build all packaged binaries for the hostPlatform
+diff --git a/mkspecs/features/qt_config.prf b/mkspecs/features/qt_config.prf
+index 93c54e3010..65552276ac 100644
+--- a/mkspecs/features/qt_config.prf
++++ b/mkspecs/features/qt_config.prf
+@@ -5,6 +5,18 @@ QMAKE_QT_CONFIG = $$[QT_HOST_DATA/get]/mkspecs/qconfig.pri
+    debug(1, "Cannot load qconfig.pri!")
+ } else {
+    debug(1, "Loaded .qconfig.pri from ($$QMAKE_QT_CONFIG)")
++
++   # detect cross compilation status dynamically for the case of
++   # switching cross and natively built qtbase
++   _crossComp = $$(XQMAKESPEC)
++   isEmpty(_crossComp) {
++      QT.global.enabled_features -= cross_compile
++      CONFIG -= cross_compile
++   } else {
++      QT.global.enabled_features += cross_compile
++      CONFIG += cross_compile
++   }
++
+    dirs = $$(QMAKEMODULES)
+    QMAKE_MODULE_PATH = $$split(dirs, $$DIRLIST_SEPARATOR)
+    QMAKE_MODULE_PATH += $$QMAKEMODULES
diff --git a/pkgs/development/libraries/qt-5/hooks/fix-qt-module-paths.sh b/pkgs/development/libraries/qt-5/hooks/fix-qt-module-paths.sh
index 33682f6f3c69..f7e3f97865a3 100644
--- a/pkgs/development/libraries/qt-5/hooks/fix-qt-module-paths.sh
+++ b/pkgs/development/libraries/qt-5/hooks/fix-qt-module-paths.sh
@@ -4,6 +4,15 @@
 #
 # Find Qt module definitions in directory _dir_ and patch the module paths.
 #
+
+lndir() {
+    local link_to_dir=$(realpath "$1")
+    local link_from_dir=$(realpath "$2")
+    for f in $(ls "$link_to_dir"); do
+        ln -s "$link_to_dir/$f" "$link_from_dir/$f"
+    done
+}
+
 fixQtModulePaths () {
     local dir="$1"
     local bin="${!outputBin}"
@@ -30,7 +39,7 @@ fixQtModulePaths () {
     if [ "z$bin" != "z$dev" ]; then
         if [ -d "$bin/bin" ]; then
             mkdir -p "$dev/bin"
-            lndir -silent "$bin/bin" "$dev/bin"
+            lndir "$bin/bin" "$dev/bin"
         fi
     fi
 }
diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 431e240ff6c8..4d4667e7fccf 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -30,12 +30,24 @@ else
     cmakeBuildType="Release"
 fi
 
-if [[ -n "@qtPlatformCross@" ]]; then
+isCrossBuild() {
+    # Check if the tool is prefixed. Will probably break on Windows.
+    # Maybe we should have a standard variable for this?
+    [[ -v AS ]] && [[ "${#AS}" -gt 2 ]]
+}
+
+if isCrossBuild; then
     # When cross compiling we're using a native-built qmake binary and
     # it will need a little help finding the target of cross compilation.
+    if [[ "$(uname)" == 'Linux' ]]; then
+       qtPlatformCross="linux-generic-g++"
+    else
+        echo "Please add a qtPlatformCross entry for $(uname)" >&2
+        exit 1
+    fi
 
     # Enable cross-compilation in qmake
-    export "XQMAKESPEC=devices/@qtPlatformCross@"
+    export "XQMAKESPEC=devices/$qtPlatformCross"
     # Use the same config for tools marked with host_build
     export "QMAKESPEC=$XQMAKESPEC"
 fi
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 56626f483fe9..cf9cde8ec762 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -11,7 +11,6 @@
   flex,
   gdb,
   gperf,
-  lndir,
   perl,
   pkg-config,
   python3,
@@ -86,6 +85,8 @@ let
       "linux-generic-g++"
     else
       throw "Please add a qtPlatformCross entry for ${plat.config}";
+  postFixupPatch = ../${lib.versions.majorMinor version}/qtbase.patch.d/0016-qtbase-cross-build-postFixup.patch;
+
 in
 
 stdenv.mkDerivation (
@@ -162,7 +163,6 @@ stdenv.mkDerivation (
         bison
         flex
         gperf
-        lndir
         perl
         pkg-config
         which
@@ -184,7 +184,7 @@ stdenv.mkDerivation (
       # out there that use cmake as their main configurator (i.e. don't depend on qmake-the-package) but
       # still need qmake&co to be available at build time. In fact, cmake scripts provided by qtbase.dev
       # itself look for those tools.
-      propagatedNativeBuildInputs = [ lndir ] ++ lib.optional isCrossBuild qtbase-bootstrap.qmake;
+      propagatedNativeBuildInputs = lib.optional isCrossBuild qtbase-bootstrap.qmake;
 
       strictDeps = true;
 
@@ -280,7 +280,6 @@ stdenv.mkDerivation (
       qtPluginPrefix = "lib/qt-${qtCompatVersion}/plugins";
       qtQmlPrefix = "lib/qt-${qtCompatVersion}/qml";
       qtDocPrefix = "share/doc/qt-${qtCompatVersion}";
-      qtPlatformCross = lib.optionalString isCrossBuild (qtPlatformCross stdenv.hostPlatform);
 
       setOutputFlags = false;
       preConfigure = ''
@@ -599,6 +598,9 @@ stdenv.mkDerivation (
         sed '/HOST_QT_TOOLS/ d' -i $dev/mkspecs/qmodule.pri
         sed '/PKG_CONFIG_LIBDIR/ d' -i $dev/mkspecs/qconfig.pri
 
+        # Dynamically detect cross-compilation. This patch breaks the build of qtbase itself, so we need to appy it late.
+        patch -p1 -d $dev < ${postFixupPatch}
+
         fixQtModulePaths "''${!outputDev}/mkspecs/modules"
         fixQtBuiltinPaths "''${!outputDev}" '*.pr?'
 
