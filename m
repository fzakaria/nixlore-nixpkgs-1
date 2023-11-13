From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] qt5.qtbase: add preliminary support for cross on Darwin
Date: Mon, 13 Nov 2023 22:01:25 +0000
Message-ID: <267311.patch.4a18f10ec1e6@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/4a18f10ec1e660a9f86c40e430f80b589e02ad1b
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/hooks/qtbase-setup-hook.sh | 15 +++---
 .../libraries/qt-5/modules/qtbase.nix         | 51 +++++++++++--------
 2 files changed, 37 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 1304328bf38b..2ec6fb001e4d 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -39,17 +39,16 @@ isCrossBuild() {
 if isCrossBuild; then
     # When cross compiling we're using a native-built qmake binary and
     # it will need a little help finding the target of cross compilation.
-    if [[ "$(uname)" == 'Linux' ]]; then
-       qtPlatformCross="linux-generic-g++"
+    if nixCrossConf="$(basename $(ls -d @dev@/mkspecs/*-nix-cross))"; then
+        # Force qmake to use this config as the target instead of QMAKE_XSPEC
+        # that was baked into it at compile time.
+        export "XQMAKESPEC=$nixCrossConf"
+        # Use the same config for tools marked with host_build
+        export "QMAKESPEC=$XQMAKESPEC"
     else
-        echo "Please add a qtPlatformCross entry for $(uname)" >&2
+        echo "Please add a qtPlatformCross entry for $($CC -dumpmachine)" >&2
         exit 1
     fi
-
-    # Enable cross-compilation in qmake
-    export "XQMAKESPEC=devices/$qtPlatformCross"
-    # Use the same config for tools marked with host_build
-    export "QMAKESPEC=$XQMAKESPEC"
 fi
 
 providesQtRuntime() {
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index cf9cde8ec762..e98a96903f9e 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -78,13 +78,23 @@
 let
   debugSymbols = debug || developerBuild;
   isCrossBuild = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
+
   qtPlatformCross =
-    plat:
-    with plat;
+    with stdenv.hostPlatform;
     if isLinux then
-      "linux-generic-g++"
+      "devices/linux-generic-g++"
+    else if isDarwin then
+      # the logic from the configure script
+      if isAarch64 then "macx-clang-arm64" else "macx-clang-x64"
+    else if isCrossBuild then
+      throw "Please add a qtPlatformCross entry for ${config}"
     else
-      throw "Please add a qtPlatformCross entry for ${plat.config}";
+      null;
+
+  # We need to keep the original mkspec name in the string for pyqt-builder to determine
+  # the target platform.
+  nixCrossConf = builtins.baseNameOf qtPlatformCross + "-nix-cross";
+
   postFixupPatch = ../${lib.versions.majorMinor version}/qtbase.patch.d/0016-qtbase-cross-build-postFixup.patch;
 
 in
@@ -292,20 +302,19 @@ stdenv.mkDerivation (
 
         ./bin/syncqt.pl -version $version
 
-        # generate a cross compilation config unconditionally so we can pass a natively-built qtbase
-        # as a build dependency for a cross build and to avoid specifying CROSS_COMPILE prefix for qmake later
-        sed -i '1 i CROSS_COMPILE=${
-          stdenv.hostPlatform.config + "-"
-        }' mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
-        echo 'QMAKE_PKG_CONFIG=''$''$(PKG_CONFIG)' >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
-
-        # does this flag propagation really do anything?
-        echo "QMAKE_LFLAGS=''${LDFLAGS}" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
-        echo "QMAKE_CFLAGS=''${CFLAGS}" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
-        echo "QMAKE_CXXFLAGS=''${CXXFLAGS}" >> mkspecs/devices/${qtPlatformCross stdenv.hostPlatform}/qmake.conf
       ''
+      # generate a cross compilation config even for native builds so we can pass a natively-built qtbase
+      # as a build dependency for a cross build and to avoid specifying CROSS_COMPILE prefix for qmake later
+      + lib.optionalString (qtPlatformCross != null) ''
+        mkdir mkspecs/${nixCrossConf}
+        echo 'CROSS_COMPILE=${stdenv.hostPlatform.config + "-"}' > mkspecs/${nixCrossConf}/qmake.conf
+        echo 'QMAKE_PKG_CONFIG=''$''$(PKG_CONFIG)' >> mkspecs/${nixCrossConf}/qmake.conf
+        echo 'include(../${qtPlatformCross}/qmake.conf)' >> mkspecs/${nixCrossConf}/qmake.conf
+        echo '#include "../${qtPlatformCross}/qplatformdefs.h"' > mkspecs/${nixCrossConf}/qplatformdefs.h
+
+      ''
+      # QT's configure script will refuse to use pkg-config unless these two environment variables are set
       + lib.optionalString isCrossBuild ''
-        # QT's configure script will refuse to use pkg-config unless these two environment variables are set
         export PKG_CONFIG_SYSROOT_DIR=/
         export PKG_CONFIG_LIBDIR=${lib.getLib pkg-config}/lib
       '';
@@ -473,6 +482,10 @@ stdenv.mkDerivation (
               "-system-libpng"
 
             ]
+            ++ lib.optional (qttranslations != null) [
+              "-translationdir"
+              "${qttranslations}/translations"
+            ]
             ++ (
               # regular build, Darwin options
               # regular build, other Unixes options
@@ -513,10 +526,6 @@ stdenv.mkDerivation (
                 "-I"
                 "${libmysqlclient}/include/mysql"
               ]
-              ++ lib.optional (qttranslations != null) [
-                "-translationdir"
-                "${qttranslations}/translations"
-              ]
 
             )
           )
@@ -524,7 +533,7 @@ stdenv.mkDerivation (
 
       # cross compilation options
       ++ lib.optionals isCrossBuild [
-        "-device ${qtPlatformCross stdenv.hostPlatform}"
+        "-xplatform ${nixCrossConf}"
         "-external-hostbindir ${qtbase-bootstrap.qmake}/bin"
       ]
 
