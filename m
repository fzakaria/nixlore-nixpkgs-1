From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/26] qt5: rework bootstrapping
Date: Mon, 13 Nov 2023 22:01:20 +0000
Message-ID: <267311.patch.bd45046e0996@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/bd45046e09962fe7184ba889ee43914afd191c3a
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add to qtbase support for building a small bootstrap package.

Move qmake and other tools from qtbase.dev to qtbase.qmake
to avoid pulling in a second version of qtbase.dev in cross builds.

Use hidden bootstrap packages for qtbase and qttools instead of
overrideScope-based staging process to solve some spurious builds
and infinite recursions.

This commit by itself will allow to cross compile only qttranslations
and qtbase.
---
 .../libraries/qt-5/5.15/default.nix           |  43 +--
 .../libraries/qt-5/modules/qtbase.nix         | 261 +++++++++++-------
 .../libraries/qt-5/modules/qttools.nix        |   3 +
 .../libraries/qt-5/modules/qttranslations.nix |  28 +-
 pkgs/development/libraries/qt-5/qtModule.nix  |  14 +-
 5 files changed, 203 insertions(+), 146 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 7a9d1a8bd61f..0e915325159b 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -18,6 +18,7 @@
   python3,
   llvmPackages_19,
   darwin,
+  buildPackages,
 
   # options
   developerBuild ? false,
@@ -260,14 +261,15 @@ let
         mkDerivation = (callPackage ../mkDerivation.nix { wrapQtAppsHook = null; }) stdenv.mkDerivation;
       };
 
-      callPackage = self.newScope {
-        inherit
-          qtCompatVersion
-          qtModule
-          srcs
-          stdenv
-          ;
+      qtbase-bootstrap = buildPackages.qt5.qtbase.override { bootstrapBuild = true; };
+      # qtbase won't be spliced here, but that's fine as it's only a buildInput
+      qttools-bootstrap = buildPackages.qt5.qttools.override {
+        qtbase = qtbase-bootstrap;
+        qtdeclarative = null;
       };
+
+      #                              ↓Things available only to packages in the scope↓
+      callPackage = self.newScope { inherit qtbase-bootstrap qttools-bootstrap stdenv; };
     in
     {
 
@@ -342,16 +344,10 @@ let
       env = callPackage ../qt-env.nix { };
 
       qmake = callPackage (
-        { qtbase }:
+        { qtbase-bootstrap }:
         makeSetupHook {
           name = "qmake-hook";
-          ${
-            if stdenv.buildPlatform == stdenv.hostPlatform then
-              "propagatedBuildInputs"
-            else
-              "depsTargetTargetPropagated"
-          } =
-            [ qtbase.dev ];
+          propagatedBuildInputs = [ qtbase-bootstrap.qmake ];
           substitutions = {
             inherit debug;
             fix_qmake_libtool = ../hooks/fix-qmake-libtool.sh;
@@ -379,25 +375,10 @@ let
       full = throw "libsForQt5.full has been removed. Please use individual packages instead."; # Added 2025-10-18
     };
 
-  baseScope = makeScopeWithSplicing' {
+  finalScope = makeScopeWithSplicing' {
     otherSplices = generateSplicesForMkScope "qt5";
     f = addPackages;
   };
 
-  bootstrapScope = baseScope.overrideScope (
-    final: prev: {
-      qtbase = prev.qtbase.override { qttranslations = null; };
-      qtdeclarative = null;
-    }
-  );
-
-  finalScope = baseScope.overrideScope (
-    final: prev: {
-      # qttranslations causes eval-time infinite recursion when
-      # cross-compiling; disabled for now.
-      qttranslations =
-        if stdenv.buildPlatform == stdenv.hostPlatform then bootstrapScope.qttranslations else null;
-    }
-  );
 in
 finalScope
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 69188b515821..5024c424c47c 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -69,6 +69,7 @@
   buildTests ? false,
   debug ? false,
   developerBuild ? false,
+  bootstrapBuild ? false,
   decryptSslTraffic ? false,
   testers,
   buildPackages,
@@ -186,6 +187,7 @@ stdenv.mkDerivation (
         "bin"
         "dev"
         "out"
+        "qmake"
       ];
 
       inherit patches;
@@ -216,6 +218,10 @@ stdenv.mkDerivation (
         sed -i 's/NO_DEFAULT_PATH//' src/gui/Qt5GuiConfigExtras.cmake.in
         sed -i '/PATHS.*NO_DEFAULT_PATH/ d' mkspecs/features/data/cmake/Qt5BasicConfig.cmake.in
 
+        # Always build uic and qvkgen for qtbase-bootstrap
+        sed -i '/^TOOLS =/ s/$/ src_tools_qvkgen src_tools_uic/' src/src.pro
+        sed -i '/^SUBDIRS += src_corelib/ s/$/ src_tools_qvkgen src_tools_uic/' src/src.pro
+
         # https://bugs.gentoo.org/803470
         sed -i 's/-lpthread/-pthread/' mkspecs/common/linux.conf src/corelib/configure.json
 
@@ -350,37 +356,166 @@ stdenv.mkDerivation (
     // {
       # TODO Remove obsolete and useless flags once the build will be totally mastered
       configureFlags = [
-        "-plugindir $(out)/$(qtPluginPrefix)"
-        "-qmldir $(out)/$(qtQmlPrefix)"
-        "-docdir $(out)/$(qtDocPrefix)"
-
+        # common options for all types of builds
         "-verbose"
         "-confirm-license"
         "-opensource"
 
         "-release"
         "-shared"
-        "-accessibility"
-        "-optimized-qmake"
         # for separateDebugInfo
         "-no-strip"
-        "-system-proxies"
         "-pkg-config"
 
-        "-gui"
-        "-widgets"
-        "-opengl desktop"
+        "-make tools"
+        "-${lib.optionalString (!buildExamples || bootstrapBuild) "no"}make examples"
+        "-${lib.optionalString (!buildTests) "no"}make tests"
+
         "-icu"
         "-L"
         "${icu.out}/lib"
         "-I"
         "${icu.dev}/include"
         "-pch"
+        "-system-zlib"
+        "-L"
+        "${zlib.out}/lib"
+        "-I"
+        "${zlib.dev}/include"
+
       ]
+      ++ (
+        if stdenv.hostPlatform.isDarwin then
+          [
+            "-no-fontconfig"
+            "-no-framework"
+            "-no-rpath"
+          ]
+        else
+          [
+            "-rpath"
+          ]
+      )
+      # a bare bones build only to get build tools and mkspecs
+      ++ (
+        if bootstrapBuild then
+          [
+            # We probably can go slimmer than this with some patching and/or selective run of Makefiles
+            # but this is already good enough.
+            "-no-gui"
+            "-no-widgets"
+            "-no-feature-sqlmodel"
+            "-no-sql-sqlite"
+            "-no-feature-bearermanagement"
+            "-no-feature-netlistmgr"
+            "-no-feature-networkdiskcache"
+            "-no-feature-networkinterface"
+            "-no-feature-networkproxy"
+            "-no-feature-concurrent"
+            "-no-feature-dnslookup"
+            "-no-feature-dtls"
+            "-no-feature-ftp"
+            "-no-feature-http"
+            "-no-feature-gssapi"
+            "-no-feature-localserver"
+            "-no-feature-ocsp"
+            "-no-feature-socks5"
+            "-no-feature-sspi"
+            "-no-feature-udpsocket"
+          ]
+        else
+          (
+            # regular build, platform-independent options
+            [
+              "-gui"
+              "-widgets"
+              "-opengl desktop"
+              "-accessibility"
+              "-system-proxies"
+              "-make libs"
+
+              "-plugindir $(out)/$(qtPluginPrefix)"
+              "-qmldir $(out)/$(qtQmlPrefix)"
+              "-docdir $(out)/$(qtDocPrefix)"
+
+              "-system-libjpeg"
+              "-L"
+              "${libjpeg.out}/lib"
+              "-I"
+              "${libjpeg.dev}/include"
+              "-system-harfbuzz"
+              "-L"
+              "${harfbuzz.out}/lib"
+              "-I"
+              "${harfbuzz.dev}/include"
+              "-system-pcre"
+              "-openssl-linked"
+              "-L"
+              "${lib.getLib openssl}/lib"
+              "-I"
+              "${openssl.dev}/include"
+              "-system-sqlite"
+              "-${if mysqlSupport then "plugin" else "no"}-sql-mysql"
+              "-${if libpq != null then "plugin" else "no"}-sql-psql"
+              "-system-libpng"
+
+            ]
+            ++ (
+              # regular build, Darwin options
+              # regular build, other Unixes options
+              [
+                "-xcb"
+                "-qpa xcb"
+                "-L"
+                "${libX11.out}/lib"
+                "-I"
+                "${libX11.out}/include"
+                "-L"
+                "${libXext.out}/lib"
+                "-I"
+                "${libXext.out}/include"
+                "-L"
+                "${libXrender.out}/lib"
+                "-I"
+                "${libXrender.out}/include"
+
+                "-${lib.optionalString (cups == null) "no-"}cups"
+                "-dbus-linked"
+                "-glib"
+              ]
+              ++ lib.optional withGtk3 "-gtk"
+              ++ lib.optional withLibinput "-libinput"
+              ++ [
+                "-inotify"
+              ]
+              ++ lib.optionals (cups != null) [
+                "-L"
+                "${cups.lib}/lib"
+                "-I"
+                "${cups.dev}/include"
+              ]
+              ++ lib.optionals mysqlSupport [
+                "-L"
+                "${libmysqlclient}/lib/mysql"
+                "-I"
+                "${libmysqlclient}/include/mysql"
+              ]
+              ++ lib.optional (qttranslations != null) [
+                "-translationdir"
+                "${qttranslations}/translations"
+              ]
+
+            )
+          )
+      )
+
+      # cross compilation options
       ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
         "-device ${qtPlatformCross stdenv.hostPlatform}"
         "-device-option CROSS_COMPILE=${stdenv.cc.targetPrefix}"
       ]
+
+      # debugging options
       ++ lib.optional debugSymbols "-debug"
       ++ lib.optionals developerBuild [
         "-developer-build"
@@ -389,6 +524,8 @@ stdenv.mkDerivation (
       ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
         "-no-warnings-are-errors"
       ]
+
+      # CPU features support
       ++ (
         if (!stdenv.hostPlatform.isx86_64) then
           [
@@ -408,96 +545,24 @@ stdenv.mkDerivation (
       ++ [
         "-no-mips_dsp"
         "-no-mips_dspr2"
-      ]
-      ++ [
-        "-system-zlib"
-        "-L"
-        "${zlib.out}/lib"
-        "-I"
-        "${zlib.dev}/include"
-        "-system-libjpeg"
-        "-L"
-        "${libjpeg.out}/lib"
-        "-I"
-        "${libjpeg.dev}/include"
-        "-system-harfbuzz"
-        "-L"
-        "${harfbuzz.out}/lib"
-        "-I"
-        "${harfbuzz.dev}/include"
-        "-system-pcre"
-        "-openssl-linked"
-        "-L"
-        "${lib.getLib openssl}/lib"
-        "-I"
-        "${openssl.dev}/include"
-        "-system-sqlite"
-        "-${if mysqlSupport then "plugin" else "no"}-sql-mysql"
-        "-${if libpq != null then "plugin" else "no"}-sql-psql"
-        "-system-libpng"
-
-        "-make libs"
-        "-make tools"
-        "-${lib.optionalString (!buildExamples) "no"}make examples"
-        "-${lib.optionalString (!buildTests) "no"}make tests"
-      ]
-      ++ (
-        if stdenv.hostPlatform.isDarwin then
-          [
-            "-no-fontconfig"
-            "-no-framework"
-            "-no-rpath"
-          ]
-        else
-          [
-            "-rpath"
-          ]
-          ++ [
-            "-xcb"
-            "-qpa xcb"
-            "-L"
-            "${libX11.out}/lib"
-            "-I"
-            "${libX11.out}/include"
-            "-L"
-            "${libXext.out}/lib"
-            "-I"
-            "${libXext.out}/include"
-            "-L"
-            "${libXrender.out}/lib"
-            "-I"
-            "${libXrender.out}/include"
-
-            "-${lib.optionalString (cups == null) "no-"}cups"
-            "-dbus-linked"
-            "-glib"
-          ]
-          ++ lib.optional withGtk3 "-gtk"
-          ++ lib.optional withLibinput "-libinput"
-          ++ [
-            "-inotify"
-          ]
-          ++ lib.optionals (cups != null) [
-            "-L"
-            "${cups.lib}/lib"
-            "-I"
-            "${cups.dev}/include"
-          ]
-          ++ lib.optionals mysqlSupport [
-            "-L"
-            "${libmysqlclient}/lib/mysql"
-            "-I"
-            "${libmysqlclient}/include/mysql"
-          ]
-          ++ lib.optional (qttranslations != null) [
-            "-translationdir"
-            "${qttranslations}/translations"
-          ]
-      );
+      ];
 
       # Move selected outputs.
+      # I don't want to patch moveQtDevTools to support qmake output, so here's a bit of moving binaries around
       postInstall = ''
         moveToOutput "mkspecs" "$dev"
+
+        # Move development tools to $dev and update paths to them in mkspecs
+        moveQtDevTools
+
+        # Move all binaries to $qmake
+        mkdir -p "$qmake/bin"
+        mv "$dev"/bin/* "$qmake/bin/"
+        moveToOutput "bin" "$qmake"
+
+        # Symlinks from $dev to $qmake for backward compatibility
+        mkdir -p "$dev/bin"
+        lndir "$qmake/bin" "$dev/bin"
       '';
 
       devTools = [
@@ -518,10 +583,6 @@ stdenv.mkDerivation (
         fixQtModulePaths "''${!outputDev}/mkspecs/modules"
         fixQtBuiltinPaths "''${!outputDev}" '*.pr?'
 
-        # Move development tools to $dev
-        moveQtDevTools
-        moveToOutput bin "$dev"
-
         # fixup .pc file (where to find 'moc' etc.)
         sed -i "$dev/lib/pkgconfig/Qt5Core.pc" \
           -e "/^host_bins=/ c host_bins=$dev/bin"
diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
index 438300124964..d9d49dbdc844 100644
--- a/pkgs/development/libraries/qt-5/modules/qttools.nix
+++ b/pkgs/development/libraries/qt-5/modules/qttools.nix
@@ -38,6 +38,9 @@ qtModule {
     })
   ];
 
+  # Bootstrap build produces no out, and that makes nix unhappy and results in an unannotated failure for remote builds.
+  postFixup = "[ -e $out ] || mkdir $out";
+
   devTools = [
     "bin/qcollectiongenerator"
     "bin/linguist"
diff --git a/pkgs/development/libraries/qt-5/modules/qttranslations.nix b/pkgs/development/libraries/qt-5/modules/qttranslations.nix
index bcd52cdc4a8f..d3891628e87d 100644
--- a/pkgs/development/libraries/qt-5/modules/qttranslations.nix
+++ b/pkgs/development/libraries/qt-5/modules/qttranslations.nix
@@ -1,7 +1,23 @@
-{ qtModule, qttools }:
+{
+  qtModule,
+  stdenv,
+  qtbase-bootstrap,
+  qttools-bootstrap,
+  buildPackages,
+}:
 
-qtModule {
-  pname = "qttranslations";
-  nativeBuildInputs = [ qttools ];
-  outputs = [ "out" ];
-}
+# I don't want to bother with cross compilation support for qttranslations
+# as the outputs are identical with a native-built one. It will require a small
+# fiddling with a native-built qtbase-bootstrap in buildInputs (it is there only
+# for a few configs in mkspecs) or an additional individual build of qtbase/mkspecs
+# just for the sake of this package. There's really just no point in it.
+if stdenv.hostPlatform != stdenv.buildPlatform then
+  buildPackages.qt5.qttranslations
+
+else
+  qtModule {
+    pname = "qttranslations";
+    buildInputs = [ qtbase-bootstrap.dev ];
+    nativeBuildInputs = [ qttools-bootstrap ];
+    outputs = [ "out" ];
+  }
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 04daeb222aef..9d9f4bc9788f 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -30,15 +30,11 @@ mkDerivation (
 
     buildInputs = args.buildInputs or [ ];
 
-    nativeBuildInputs =
-      (args.nativeBuildInputs or [ ])
-      ++ [
-        perl
-        qmake
-      ]
-      ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-        pkgsHostTarget.qt5.qtbase.dev
-      ];
+    nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
+      perl
+      qmake
+    ];
+
     propagatedBuildInputs =
       (lib.warnIf (args ? qtInputs) "qt5.qtModule's qtInputs argument is deprecated" args.qtInputs or [ ])
       ++ (args.propagatedBuildInputs or [ ]);
