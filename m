From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] qt5: remove most cross conditionals
Date: Sun, 05 Nov 2023 04:50:42 +0000
Message-ID: <265573.patch.489bb7a966cb@nixpkgs.nixlore.dev>
In-Reply-To: <265573@nixpkgs.nixlore.dev>
References: <265573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265573/commits/489bb7a966cbd6e31d89abb10f668dd9c666ee2e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit removes most of the cross-compile conditionals introduced by

- https://github.com/NixOS/nixpkgs/pull/264965

Since this removal causes rebuilds for the native packages, it must
go to staging
---
 .../libraries/qt-5/modules/qtbase.nix         | 17 +++++----
 .../libraries/qt-5/modules/qtwebengine.nix    | 36 ++++++++++---------
 pkgs/development/python-modules/pyqt/5.x.nix  |  8 -----
 .../python-modules/pyqtwebengine/default.nix  |  6 ----
 4 files changed, 27 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 67e9bd5440d1..5985650234da 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -88,12 +88,12 @@ stdenv.mkDerivation (finalAttrs: ({
   nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which ]
     ++ lib.optionals stdenv.isDarwin [ xcbuild ];
 
-  } // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
-    # `qtbase` expects to find `cc` (with no prefix) in the
-    # `$PATH`, so the following is needed even if
-    # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
-    depsBuildBuild = [ buildPackages.stdenv.cc ];
-  } // {
+  # `qtbase` expects to find `cc` (with no prefix) in the
+  # `$PATH`, so the following is needed even if
+  # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
+  depsBuildBuild = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+    buildPackages.stdenv.cc
+  ];
 
   propagatedNativeBuildInputs = [ lndir ];
 
@@ -226,7 +226,7 @@ stdenv.mkDerivation (finalAttrs: ({
       ''-DNIXPKGS_QGTK3_XDG_DATA_DIRS="${gtk3}/share/gsettings-schemas/${gtk3.name}"''
       ''-DNIXPKGS_QGTK3_GIO_EXTRA_MODULES="${dconf.lib}/lib/gio/modules"''
     ] ++ lib.optional decryptSslTraffic "-DQT_DECRYPT_SSL_TRAFFIC");
-  } // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
+
     NIX_CFLAGS_COMPILE_FOR_BUILD = toString ([
       "-Wno-warn=free-nonheap-object"
       "-Wno-free-nonheap-object"
@@ -241,9 +241,8 @@ stdenv.mkDerivation (finalAttrs: ({
   # To prevent these failures, we need to override PostgreSQL detection.
   PSQL_LIBS = lib.optionalString (postgresql != null) "-L${postgresql.lib}/lib -lpq";
 
-  } // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
   configurePlatforms = [ ];
-  } // {
+
   # TODO Remove obsolete and useless flags once the build will be totally mastered
   configureFlags = [
     "-plugindir $(out)/$(qtPluginPrefix)"
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 58f90763a245..6feee1d4da53 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -63,11 +63,12 @@ qtModule ({
   pname = "qtwebengine";
   nativeBuildInputs = [
     bison flex git gperf ninja pkg-config python which gn nodejs
-  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     perl
-    lndir (lib.getDev pkgsBuildTarget.targetPackages.qt5.qtbase)
+    lndir
+    (lib.getDev pkgsBuildTarget.targetPackages.qt5.qtbase)
     pkgsBuildBuild.pkg-config
     (lib.getDev pkgsBuildTarget.targetPackages.qt5.qtquickcontrols)
+  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     pkg-config-wrapped-without-prefix
   ] ++ lib.optional stdenv.isDarwin xcbuild;
   doCheck = true;
@@ -164,13 +165,15 @@ qtModule ({
     "NIX_CFLAGS_LINK_${buildPackages.stdenv.cc.suffixSalt}" = "-Wl,--no-warn-search-mismatch";
   };
 
+  configurePlatforms = [ ];
+
   preConfigure = ''
     export NINJAFLAGS=-j$NIX_BUILD_CORES
 
     if [ -d "$PWD/tools/qmake" ]; then
         QMAKEPATH="$PWD/tools/qmake''${QMAKEPATH:+:}$QMAKEPATH"
     fi
-  '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+
     export QMAKE_CC=$CC
     export QMAKE_CXX=$CXX
     export QMAKE_LINK=$CXX
@@ -181,6 +184,13 @@ qtModule ({
     ++ lib.optional (pipewireSupport && stdenv.buildPlatform == stdenv.hostPlatform) "-webengine-webrtc-pipewire"
     ++ lib.optional enableProprietaryCodecs "-proprietary-codecs";
 
+  depsBuildBuild = [
+    pkgsBuildBuild.stdenv
+    zlib
+    nss
+    nspr
+  ];
+
   propagatedBuildInputs = [
     qtdeclarative qtquickcontrols qtlocation qtwebchannel
 
@@ -276,7 +286,12 @@ qtModule ({
   dontUseNinjaBuild = true;
   dontUseNinjaInstall = true;
 
-  postInstall = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+  # to get progress output in `nix-build` and `nix build -L`
+  preBuild = ''
+    export TERM=dumb
+  '';
+
+  postInstall = ''
     mkdir -p $out/libexec
   '' + lib.optionalString stdenv.isLinux ''
     cat > $out/libexec/qt.conf <<EOF
@@ -312,17 +327,4 @@ qtModule ({
     timeout = 24 * 3600;
   };
 
-} // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
-  configurePlatforms = [ ];
-  # to get progress output in `nix-build` and `nix build -L`
-  preBuild = ''
-    export TERM=dumb
-  '';
-  depsBuildBuild = [
-    pkgsBuildBuild.stdenv
-    zlib
-    nss
-    nspr
-  ];
-
 })
diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index c514b9f83584..ef290d3e0f9c 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -115,16 +115,11 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     pkg-config
-  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-    libsForQt5.qmake
-  ] ++ [
     setuptools
     lndir
     sip
   ] ++ (with pkgsBuildTarget.targetPackages.libsForQt5; [
-  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     qmake
-  ] ++ [
     qtbase
     qtsvg
     qtdeclarative
@@ -141,9 +136,6 @@ buildPythonPackage rec {
 
   buildInputs = with libsForQt5; [
     dbus
-  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-    qtbase
-  ] ++ [
     qtsvg
     qtdeclarative
     pyqt-builder
diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index 71abe839a789..068f31cc4a67 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -30,17 +30,12 @@ in buildPythonPackage (rec {
   nativeBuildInputs = [
     pkg-config
     qmake
-  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
-    sip
-  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     buildPackages.python3Packages.sip
-  ] ++ [
     qtbase
     qtsvg
     qtwebengine
     pyqt-builder
     pythonPackages.setuptools
-  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     qtdeclarative
   ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
     autoSignDarwinBinariesHook
@@ -51,7 +46,6 @@ in buildPythonPackage (rec {
     qtbase
     qtsvg
     qtwebengine
-  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     qtwebchannel
     qtdeclarative
   ];
