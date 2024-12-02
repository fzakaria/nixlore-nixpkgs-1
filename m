From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6: 6.8.0 -> 6.8.1, reorganize everything
Date: Mon, 02 Dec 2024 10:40:03 +0000
Message-ID: <361047.patch.2873053688b9@nixpkgs.nixlore.dev>
In-Reply-To: <361047@nixpkgs.nixlore.dev>
References: <361047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361047/commits/2873053688b964478727782f2fbc34365bfe93f8
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- move patches to their corresponding modules
- inline patches list for qtbase into the expression itself
- don't treat patches as series, as they are not
- clean up outdated headers from all the patches
- drop doc tools patch, replace it with setting newly added cmake var in a hook
- add a new patch to disable SBOM generation that's very broken with split installs
---
 pkgs/development/libraries/qt-6/default.nix   |  34 +-
 pkgs/development/libraries/qt-6/fetch.sh      |   2 +-
 .../libraries/qt-6/hooks/qtbase-setup-hook.sh |  20 +-
 .../libraries/qt-6/modules/qtbase.nix         | 265 ---------------
 .../allow-translations-outside-prefix.patch   |  11 +
 .../libraries/qt-6/modules/qtbase/default.nix | 288 ++++++++++++++++
 .../derive-plugin-load-path-from-PATH.patch   |  18 +
 .../qtbase/find-qmlimportscanner.patch        |  13 +
 .../qt-6/modules/qtbase/no-sbom.patch         |  11 +
 .../qtbase/qmake-always-use-libname.patch     |  28 ++
 .../modules/qtbase/qmake-fix-includedir.patch |  12 +
 .../qtbase/qmlimportscanner-import-path.patch |  16 +
 .../qtbase/skip-missing-qml-directory.patch   |  17 +
 .../modules/qtbase/use-cmake-from-path.patch  |  34 ++
 .../libraries/qt-6/modules/qtdeclarative.nix  |  61 ----
 .../qt-6/modules/qtdeclarative/default.nix    |  33 ++
 .../qtdeclarative/disable-disk-cache.patch    |  17 +
 .../use-versioned-import-path.patch           |  10 +
 .../libraries/qt-6/modules/qtmqtt.nix         |   4 +-
 .../libraries/qt-6/modules/qtmultimedia.nix   |  54 ---
 .../qt-6/modules/qtmultimedia/default.nix     |  54 +++
 .../fix-qtgui-include-incorrect-case.patch    |  11 +
 .../windows-no-uppercase-libs.patch           |  11 +
 .../windows-resolve-function-name.patch       |  28 ++
 .../libraries/qt-6/modules/qttools.nix        |  37 ---
 .../qt-6/modules/qttools/default.nix          |  37 +++
 .../qt-6/modules/qttools/paths.patch          |  25 ++
 .../libraries/qt-6/modules/qtwayland.nix      |  10 +
 .../libraries/qt-6/modules/qtwebengine.nix    | 271 ---------------
 .../qt-6/modules/qtwebengine/default.nix      | 271 +++++++++++++++
 .../modules/qtwebengine/link-pulseaudio.patch |  10 +
 .../modules/qtwebengine/locales-path.patch    |  29 ++
 .../modules/qtwebengine/xkb-includes.patch    |  12 +
 ...ays-use-libname-instead-of-absolute-.patch |  32 --
 ...qtdeclarative-disable-qml-disk-cache.patch |  26 --
 ...arative-also-use-versioned-qml-paths.patch |  21 --
 ...x-includedir-in-generated-pkg-config.patch |  23 --
 ...-qt-cmake-always-use-cmake-from-path.patch |  48 ---
 .../0005-qtbase-find-tools-in-PATH.patch      |  42 ---
 ...mlimportscanner-the-QML2_IMPORT_PATH.patch |  27 --
 ...se-allow-translations-outside-prefix.patch |  13 -
 ...mportscanner-in-macdeployqt-via-envi.patch |  32 --
 ...the-QML-folder-of-this-library-does-.patch |  32 --
 ...se-derive-plugin-load-path-from-PATH.patch |  29 --
 .../fix-qtgui-include-incorrect-case.patch    |  13 -
 ...multimedia-windows-no-uppercase-libs.patch |  13 -
 ...imedia-windows-resolve-function-name.patch |  30 --
 .../qt-6/patches/qttools-paths.patch          |  27 --
 .../patches/qtwebengine-link-pulseaudio.patch |  12 -
 .../patches/qtwebengine-locales-path.patch    |  41 ---
 .../patches/qtwebengine-xkb-includes.patch    |  12 -
 pkgs/development/libraries/qt-6/srcs.nix      | 312 +++++++++---------
 52 files changed, 1181 insertions(+), 1358 deletions(-)
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtbase.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/allow-translations-outside-prefix.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/default.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/derive-plugin-load-path-from-PATH.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/find-qmlimportscanner.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/no-sbom.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/qmake-always-use-libname.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/qmake-fix-includedir.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/qmlimportscanner-import-path.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/skip-missing-qml-directory.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtbase/use-cmake-from-path.patch
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtdeclarative/disable-disk-cache.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtdeclarative/use-versioned-import-path.patch
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtmultimedia/fix-qtgui-include-incorrect-case.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-no-uppercase-libs.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-resolve-function-name.patch
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qttools.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qttools/default.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qttools/paths.patch
 delete mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/link-pulseaudio.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtwebengine/xkb-includes.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0001-qtbase-qmake-always-use-libname-instead-of-absolute-.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0001-qtdeclarative-disable-qml-disk-cache.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0002-qtdeclarative-also-use-versioned-qml-paths.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0003-qtbase-qmake-fix-includedir-in-generated-pkg-config.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0004-qtbase-qt-cmake-always-use-cmake-from-path.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0005-qtbase-find-tools-in-PATH.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0006-qtbase-pass-to-qmlimportscanner-the-QML2_IMPORT_PATH.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0007-qtbase-allow-translations-outside-prefix.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0008-qtbase-find-qmlimportscanner-in-macdeployqt-via-envi.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0009-qtbase-check-in-the-QML-folder-of-this-library-does-.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/0010-qtbase-derive-plugin-load-path-from-PATH.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/fix-qtgui-include-incorrect-case.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/qtmultimedia-windows-no-uppercase-libs.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/qtmultimedia-windows-resolve-function-name.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/qttools-paths.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/qtwebengine-link-pulseaudio.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/qtwebengine-locales-path.patch
 delete mode 100644 pkgs/development/libraries/qt-6/patches/qtwebengine-xkb-includes.patch

diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index 96a498c5f195..a664247dfbcd 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -56,34 +56,10 @@ let
         inherit darwinVersionInputs;
       };
 
-      qtbase = callPackage ./modules/qtbase.nix {
+      qtbase = callPackage ./modules/qtbase {
         withGtk3 = !stdenv.hostPlatform.isMinGW;
         inherit darwinVersionInputs;
         inherit (srcs.qtbase) src version;
-        patches = [
-          ./patches/0001-qtbase-qmake-always-use-libname-instead-of-absolute-.patch
-          ./patches/0003-qtbase-qmake-fix-includedir-in-generated-pkg-config.patch
-          ./patches/0004-qtbase-qt-cmake-always-use-cmake-from-path.patch
-          ./patches/0005-qtbase-find-tools-in-PATH.patch
-          ./patches/0006-qtbase-pass-to-qmlimportscanner-the-QML2_IMPORT_PATH.patch
-          ./patches/0007-qtbase-allow-translations-outside-prefix.patch
-          ./patches/0008-qtbase-find-qmlimportscanner-in-macdeployqt-via-envi.patch
-          ./patches/0009-qtbase-check-in-the-QML-folder-of-this-library-does-.patch
-          ./patches/0010-qtbase-derive-plugin-load-path-from-PATH.patch
-          # Backport patch for https://bugs.kde.org/show_bug.cgi?id=493116
-          # FIXME: remove for 6.8.1
-          (fetchpatch2 {
-            url = "https://github.com/qt/qtbase/commit/2ea3abed0125d81ca4f3bacb9650db7314657332.patch";
-            hash = "sha256-mdTdwhJtebuLUQRo+y1XUrrzgqG9G7GvPQwvrXLycJI=";
-          })
-
-          # Backport patch to fix plugin loading through symlinks
-          # FIXME: remove for 6.8.1
-          (fetchpatch2 {
-            url = "https://github.com/qt/qtbase/commit/e25150ca29437ab315e3686aa801b8636e201e2a.patch";
-            hash = "sha256-8WOjjffI48Vlx7gQIiOzfUtPloLys5lf06RQi1lsTys=";
-          })
-        ];
       };
       env = callPackage ./qt-env.nix { };
       full = callPackage
@@ -135,7 +111,7 @@ let
       qtcharts = callPackage ./modules/qtcharts.nix { };
       qtconnectivity = callPackage ./modules/qtconnectivity.nix { };
       qtdatavis3d = callPackage ./modules/qtdatavis3d.nix { };
-      qtdeclarative = callPackage ./modules/qtdeclarative.nix { };
+      qtdeclarative = callPackage ./modules/qtdeclarative { };
       qtdoc = callPackage ./modules/qtdoc.nix { };
       qtgraphs = callPackage ./modules/qtgraphs.nix { };
       qtgrpc = callPackage ./modules/qtgrpc.nix { };
@@ -144,7 +120,7 @@ let
       qtlanguageserver = callPackage ./modules/qtlanguageserver.nix { };
       qtlocation = callPackage ./modules/qtlocation.nix { };
       qtlottie = callPackage ./modules/qtlottie.nix { };
-      qtmultimedia = callPackage ./modules/qtmultimedia.nix {
+      qtmultimedia = callPackage ./modules/qtmultimedia {
         inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi;
       };
       qtmqtt = callPackage ./modules/qtmqtt.nix { };
@@ -162,12 +138,12 @@ let
       qtremoteobjects = callPackage ./modules/qtremoteobjects.nix { };
       qtsvg = callPackage ./modules/qtsvg.nix { };
       qtscxml = callPackage ./modules/qtscxml.nix { };
-      qttools = callPackage ./modules/qttools.nix { };
+      qttools = callPackage ./modules/qttools { };
       qttranslations = callPackage ./modules/qttranslations.nix { };
       qtvirtualkeyboard = callPackage ./modules/qtvirtualkeyboard.nix { };
       qtwayland = callPackage ./modules/qtwayland.nix { };
       qtwebchannel = callPackage ./modules/qtwebchannel.nix { };
-      qtwebengine = callPackage ./modules/qtwebengine.nix {
+      qtwebengine = callPackage ./modules/qtwebengine {
         inherit (darwin) autoSignDarwinBinariesHook bootstrap_cmds;
       };
       qtwebsockets = callPackage ./modules/qtwebsockets.nix { };
diff --git a/pkgs/development/libraries/qt-6/fetch.sh b/pkgs/development/libraries/qt-6/fetch.sh
index 8ae22eecfa05..183e6e5b2028 100644
--- a/pkgs/development/libraries/qt-6/fetch.sh
+++ b/pkgs/development/libraries/qt-6/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.qt.io/official_releases/qt/6.8/6.8.0/submodules/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.qt.io/official_releases/qt/6.8/6.8.1/submodules/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index 48beac0b04fa..44e48db7dad8 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -35,16 +35,18 @@ else # Only set up Qt once.
     }
     envBuildHostHooks+=(qmakePathHook)
 
-    export QTTOOLSPATH=
-
-    declare -Ag qttoolsPathSeen=()
+    declare -g qttoolsPathSeen=
     qtToolsHook() {
-        # Skip this path if we have seen it before.
-        # MUST use 'if' because 'qttoolsPathSeen[$]' may be unset.
-        if [ -n "${qttoolsPathSeen[$1]-}" ]; then return; fi
-        qttoolsPathSeen[$1]=1
-        if [ -d "$1/libexec" ]; then
-            QTTOOLSPATH="${QTTOOLSPATH}${QTTOOLSPATH:+:}$1/libexec"
+        if [ -f "$1/libexec/qhelpgenerator" ]; then
+            if [[ -n "${qtToolsPathSeen:-}" && "${qttoolsPathSeen:-}" != "$1" ]]; then
+                echo >&2 "Error: detected mismatched Qt dependencies:"
+                echo >&2 "    $1"
+                echo >&2 "    $qttoolsPathSeen"
+                exit 1
+            fi
+
+            qttoolsPathSeen=$1
+            appendToVar cmakeFlags "-DQT_OPTIONAL_TOOLS_PATH=$1"
         fi
     }
     addEnvHooks "$hostOffset" qtToolsHook
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
deleted file mode 100644
index b57099ba0c00..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ /dev/null
@@ -1,265 +0,0 @@
-{ stdenv
-, lib
-, src
-, patches ? [ ]
-, version
-, bison
-, flex
-, gperf
-, lndir
-, perl
-, pkg-config
-, which
-, cmake
-, ninja
-, xmlstarlet
-, libproxy
-, xorg
-, zstd
-, double-conversion
-, util-linux
-, systemd
-, systemdSupport ? stdenv.hostPlatform.isLinux
-, libb2
-, md4c
-, mtdev
-, lksctp-tools
-, libselinux
-, libsepol
-, vulkan-headers
-, vulkan-loader
-, libthai
-, libdrm
-, libdatrie
-, lttng-ust
-, libepoxy
-, dbus
-, fontconfig
-, freetype
-, glib
-, harfbuzz
-, icu
-, libX11
-, libXcomposite
-, libXext
-, libXi
-, libXrender
-, libjpeg
-, libpng
-, libxcb
-, libxkbcommon
-, libxml2
-, libxslt
-, openssl
-, pcre
-, pcre2
-, sqlite
-, udev
-, xcbutil
-, xcbutilimage
-, xcbutilkeysyms
-, xcbutilrenderutil
-, xcbutilwm
-, zlib
-, at-spi2-core
-, unixODBC
-, unixODBCDrivers
-  # darwin
-, moveBuildTree
-, darwinVersionInputs
-, xcbuild
-  # mingw
-, pkgsBuildBuild
-  # optional dependencies
-, cups
-, libmysqlclient
-, postgresql
-, withGtk3 ? false
-, dconf
-, gtk3
-, withLibinput ? false
-, libinput
-  # options
-, libGLSupported ? stdenv.hostPlatform.isLinux
-, libGL
-, qttranslations ? null
-}:
-
-let
-  isCrossBuild = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-in
-stdenv.mkDerivation rec {
-  pname = "qtbase";
-
-  inherit src version;
-
-  propagatedBuildInputs = [
-    libxml2
-    libxslt
-    openssl
-    sqlite
-    zlib
-    # Text rendering
-    harfbuzz
-    icu
-    # Image formats
-    libjpeg
-    libpng
-    pcre2
-    pcre
-    zstd
-    libb2
-    md4c
-    double-conversion
-  ] ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
-    libproxy
-    dbus
-    glib
-    # unixODBC drivers
-    unixODBC
-    unixODBCDrivers.psql
-    unixODBCDrivers.sqlite
-    unixODBCDrivers.mariadb
-  ] ++ lib.optionals systemdSupport [
-    systemd
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    util-linux
-    mtdev
-    lksctp-tools
-    libselinux
-    libsepol
-    lttng-ust
-    vulkan-headers
-    vulkan-loader
-    libthai
-    libdrm
-    libdatrie
-    udev
-    # Text rendering
-    fontconfig
-    freetype
-    # X11 libs
-    libX11
-    libXcomposite
-    libXext
-    libXi
-    libXrender
-    libxcb
-    libxkbcommon
-    xcbutil
-    xcbutilimage
-    xcbutilkeysyms
-    xcbutilrenderutil
-    xcbutilwm
-    xorg.libXdmcp
-    xorg.libXtst
-    xorg.xcbutilcursor
-    libepoxy
-  ] ++ lib.optionals libGLSupported [
-    libGL
-  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
-    vulkan-headers
-    vulkan-loader
-  ] ++ lib.optional (cups != null && lib.meta.availableOn stdenv.hostPlatform cups) cups;
-
-  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform at-spi2-core) [
-    at-spi2-core
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin darwinVersionInputs
-  ++ lib.optional withGtk3 gtk3
-  ++ lib.optional withLibinput libinput
-  ++ lib.optional (libmysqlclient != null && !stdenv.hostPlatform.isMinGW) libmysqlclient
-  ++ lib.optional (postgresql != null && lib.meta.availableOn stdenv.hostPlatform postgresql) postgresql;
-
-  nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which cmake xmlstarlet ninja ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
-
-  propagatedNativeBuildInputs = [ lndir ]
-    # I’m not sure if this is necessary, but the macOS mkspecs stuff
-    # tries to call `xcrun xcodebuild`, so better safe than sorry.
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild ];
-
-  strictDeps = true;
-
-  enableParallelBuilding = true;
-
-  inherit patches;
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # TODO: Verify that this catches all the occurrences?
-    for file in \
-      cmake/QtPublicAppleHelpers.cmake \
-      mkspecs/features/mac/asset_catalogs.prf \
-      mkspecs/features/mac/default_pre.prf \
-      mkspecs/features/mac/sdk.mk \
-      mkspecs/features/mac/sdk.prf \
-      mkspecs/features/permissions.prf \
-      src/corelib/Qt6CoreMacros.cmake
-    do
-      substituteInPlace "$file" \
-        --replace-quiet /usr/bin/xcrun '${lib.getExe' xcbuild "xcrun"}' \
-        --replace-quiet /usr/bin/xcode-select '${lib.getExe' xcbuild "xcode-select"}' \
-        --replace-quiet /usr/libexec/PlistBuddy '${lib.getExe' xcbuild "PlistBuddy"}'
-    done
-
-    substituteInPlace mkspecs/common/macx.conf \
-      --replace-fail 'CONFIG += ' 'CONFIG += no_default_rpath '
-  '';
-
-  fix_qt_builtin_paths = ../hooks/fix-qt-builtin-paths.sh;
-  fix_qt_module_paths = ../hooks/fix-qt-module-paths.sh;
-  preHook = ''
-    . "$fix_qt_builtin_paths"
-    . "$fix_qt_module_paths"
-  '';
-
-  qtPluginPrefix = "lib/qt-6/plugins";
-  qtQmlPrefix = "lib/qt-6/qml";
-
-  cmakeFlags = [
-    "-DQT_EMBED_TOOLCHAIN_COMPILER=OFF"
-    "-DINSTALL_PLUGINSDIR=${qtPluginPrefix}"
-    "-DINSTALL_QMLDIR=${qtQmlPrefix}"
-    "-DQT_FEATURE_libproxy=ON"
-    "-DQT_FEATURE_system_sqlite=ON"
-    "-DQT_FEATURE_openssl_linked=ON"
-  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    "-DQT_FEATURE_sctp=ON"
-    "-DQT_FEATURE_journald=${if systemdSupport then "ON" else "OFF"}"
-    "-DQT_FEATURE_vulkan=ON"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DQT_FEATURE_rpath=OFF"
-  ] ++ lib.optionals isCrossBuild [
-    "-DQT_HOST_PATH=${pkgsBuildBuild.qt6.qtbase}"
-    "-DQt6HostInfo_DIR=${pkgsBuildBuild.qt6.qtbase}/lib/cmake/Qt6HostInfo"
-  ]
-  ++ lib.optional (qttranslations != null && !isCrossBuild) "-DINSTALL_TRANSLATIONSDIR=${qttranslations}/translations";
-
-  env.NIX_CFLAGS_COMPILE = "-DNIXPKGS_QT_PLUGIN_PREFIX=\"${qtPluginPrefix}\"";
-
-  outputs = [ "out" "dev" ];
-  separateDebugInfo = true;
-
-  moveToDev = false;
-
-  postFixup = ''
-    moveToOutput      "mkspecs/modules" "$dev"
-    fixQtModulePaths  "$dev/mkspecs/modules"
-    fixQtBuiltinPaths "$out" '*.pr?'
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-
-    # FIXME: not sure why this isn't added automatically?
-    patchelf --add-rpath "${libmysqlclient}/lib/mariadb" $out/${qtPluginPrefix}/sqldrivers/libqsqlmysql.so
-  '';
-
-  dontWrapQtApps = true;
-
-  setupHook = ../hooks/qtbase-setup-hook.sh;
-
-  meta = with lib; {
-    homepage = "https://www.qt.io/";
-    description = "Cross-platform application framework for C++";
-    license = with licenses; [ fdl13Plus gpl2Plus lgpl21Plus lgpl3Plus ];
-    maintainers = with maintainers; [ milahu nickcao LunNova ];
-    platforms = platforms.unix ++ platforms.windows;
-  };
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/allow-translations-outside-prefix.patch b/pkgs/development/libraries/qt-6/modules/qtbase/allow-translations-outside-prefix.patch
new file mode 100644
index 000000000000..35e78451f186
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/allow-translations-outside-prefix.patch
@@ -0,0 +1,11 @@
+--- a/cmake/QtBuildPathsHelpers.cmake
++++ b/cmake/QtBuildPathsHelpers.cmake
+@@ -140,7 +140,7 @@ function(qt_configure_process_path name default docstring)
+         set(new_value ".")
+     elseif(rel_path MATCHES "^\.\./")
+         # INSTALL_SYSCONFDIR is allowed to be outside the prefix.
+-        if(NOT name STREQUAL "INSTALL_SYSCONFDIR")
++        if(NOT (name STREQUAL "INSTALL_SYSCONFDIR" OR name STREQUAL "INSTALL_TRANSLATIONSDIR"))
+             message(FATAL_ERROR
+                 "Path component '${name}' is outside computed install prefix: ${rel_path} ")
+         endif()
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
new file mode 100644
index 000000000000..6b6fa45e6dea
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -0,0 +1,288 @@
+{ stdenv
+, lib
+, src
+, version
+, bison
+, flex
+, gperf
+, lndir
+, perl
+, pkg-config
+, which
+, cmake
+, ninja
+, xmlstarlet
+, libproxy
+, xorg
+, zstd
+, double-conversion
+, util-linux
+, systemd
+, systemdSupport ? stdenv.hostPlatform.isLinux
+, libb2
+, md4c
+, mtdev
+, lksctp-tools
+, libselinux
+, libsepol
+, vulkan-headers
+, vulkan-loader
+, libthai
+, libdrm
+, libdatrie
+, lttng-ust
+, libepoxy
+, dbus
+, fontconfig
+, freetype
+, glib
+, harfbuzz
+, icu
+, libX11
+, libXcomposite
+, libXext
+, libXi
+, libXrender
+, libjpeg
+, libpng
+, libxcb
+, libxkbcommon
+, libxml2
+, libxslt
+, openssl
+, pcre
+, pcre2
+, sqlite
+, udev
+, xcbutil
+, xcbutilimage
+, xcbutilkeysyms
+, xcbutilrenderutil
+, xcbutilwm
+, zlib
+, at-spi2-core
+, unixODBC
+, unixODBCDrivers
+  # darwin
+, moveBuildTree
+, darwinVersionInputs
+, xcbuild
+  # mingw
+, pkgsBuildBuild
+  # optional dependencies
+, cups
+, libmysqlclient
+, postgresql
+, withGtk3 ? false
+, gtk3
+, withLibinput ? false
+, libinput
+  # options
+, libGLSupported ? stdenv.hostPlatform.isLinux
+, libGL
+, qttranslations ? null
+}:
+
+let
+  isCrossBuild = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+in
+stdenv.mkDerivation rec {
+  pname = "qtbase";
+
+  inherit src version;
+
+  propagatedBuildInputs = [
+    libxml2
+    libxslt
+    openssl
+    sqlite
+    zlib
+    # Text rendering
+    harfbuzz
+    icu
+    # Image formats
+    libjpeg
+    libpng
+    pcre2
+    pcre
+    zstd
+    libb2
+    md4c
+    double-conversion
+  ] ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
+    libproxy
+    dbus
+    glib
+    # unixODBC drivers
+    unixODBC
+    unixODBCDrivers.psql
+    unixODBCDrivers.sqlite
+    unixODBCDrivers.mariadb
+  ] ++ lib.optionals systemdSupport [
+    systemd
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    util-linux
+    mtdev
+    lksctp-tools
+    libselinux
+    libsepol
+    lttng-ust
+    vulkan-headers
+    vulkan-loader
+    libthai
+    libdrm
+    libdatrie
+    udev
+    # Text rendering
+    fontconfig
+    freetype
+    # X11 libs
+    libX11
+    libXcomposite
+    libXext
+    libXi
+    libXrender
+    libxcb
+    libxkbcommon
+    xcbutil
+    xcbutilimage
+    xcbutilkeysyms
+    xcbutilrenderutil
+    xcbutilwm
+    xorg.libXdmcp
+    xorg.libXtst
+    xorg.xcbutilcursor
+    libepoxy
+  ] ++ lib.optionals libGLSupported [
+    libGL
+  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    vulkan-headers
+    vulkan-loader
+  ] ++ lib.optional (cups != null && lib.meta.availableOn stdenv.hostPlatform cups) cups;
+
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform at-spi2-core) [
+    at-spi2-core
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin darwinVersionInputs
+  ++ lib.optional withGtk3 gtk3
+  ++ lib.optional withLibinput libinput
+  ++ lib.optional (libmysqlclient != null && !stdenv.hostPlatform.isMinGW) libmysqlclient
+  ++ lib.optional (postgresql != null && lib.meta.availableOn stdenv.hostPlatform postgresql) postgresql;
+
+  nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which cmake xmlstarlet ninja ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ moveBuildTree ];
+
+  propagatedNativeBuildInputs = [ lndir ]
+    # I’m not sure if this is necessary, but the macOS mkspecs stuff
+    # tries to call `xcrun xcodebuild`, so better safe than sorry.
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ xcbuild ];
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
+  patches = [
+    # look for Qt plugins in directories on PATH
+    ./derive-plugin-load-path-from-PATH.patch
+
+    # allow translations to be found outside of install prefix, as is the case in our split builds
+    ./allow-translations-outside-prefix.patch
+
+    # always link to libraries by name in qmake-generated build scripts
+    ./qmake-always-use-libname.patch
+    # always explicitly list includedir in qmake-generated pkg-config files
+    ./qmake-fix-includedir.patch
+
+    # don't generate SBOM files by default, they don't work with our split installs anyway
+    ./no-sbom.patch
+
+    # use cmake from PATH in qt-cmake wrapper, to avoid qtbase runtime-depending on cmake
+    ./use-cmake-from-path.patch
+
+    # macdeployqt fixes
+    # get qmlimportscanner location from environment variable
+    ./find-qmlimportscanner.patch
+    # pass QML2_IMPORT_PATH from environment to qmlimportscanner
+    ./qmlimportscanner-import-path.patch
+    # don't pass qtbase's QML directory to qmlimportscanner if it's empty
+    ./skip-missing-qml-directory.patch
+  ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # TODO: Verify that this catches all the occurrences?
+    for file in \
+      cmake/QtPublicAppleHelpers.cmake \
+      mkspecs/features/mac/asset_catalogs.prf \
+      mkspecs/features/mac/default_pre.prf \
+      mkspecs/features/mac/sdk.mk \
+      mkspecs/features/mac/sdk.prf \
+      mkspecs/features/permissions.prf \
+      src/corelib/Qt6CoreMacros.cmake
+    do
+      substituteInPlace "$file" \
+        --replace-quiet /usr/bin/xcrun '${lib.getExe' xcbuild "xcrun"}' \
+        --replace-quiet /usr/bin/xcode-select '${lib.getExe' xcbuild "xcode-select"}' \
+        --replace-quiet /usr/libexec/PlistBuddy '${lib.getExe' xcbuild "PlistBuddy"}'
+    done
+
+    substituteInPlace mkspecs/common/macx.conf \
+      --replace-fail 'CONFIG += ' 'CONFIG += no_default_rpath '
+  '';
+
+  fix_qt_builtin_paths = ../../hooks/fix-qt-builtin-paths.sh;
+  fix_qt_module_paths = ../../hooks/fix-qt-module-paths.sh;
+  preHook = ''
+    . "$fix_qt_builtin_paths"
+    . "$fix_qt_module_paths"
+  '';
+
+  qtPluginPrefix = "lib/qt-6/plugins";
+  qtQmlPrefix = "lib/qt-6/qml";
+
+  cmakeFlags = [
+    "-DQT_EMBED_TOOLCHAIN_COMPILER=OFF"
+    "-DINSTALL_PLUGINSDIR=${qtPluginPrefix}"
+    "-DINSTALL_QMLDIR=${qtQmlPrefix}"
+    "-DQT_FEATURE_libproxy=ON"
+    "-DQT_FEATURE_system_sqlite=ON"
+    "-DQT_FEATURE_openssl_linked=ON"
+  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    "-DQT_FEATURE_sctp=ON"
+    "-DQT_FEATURE_journald=${if systemdSupport then "ON" else "OFF"}"
+    "-DQT_FEATURE_vulkan=ON"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DQT_FEATURE_rpath=OFF"
+  ] ++ lib.optionals isCrossBuild [
+    "-DQT_HOST_PATH=${pkgsBuildBuild.qt6.qtbase}"
+    "-DQt6HostInfo_DIR=${pkgsBuildBuild.qt6.qtbase}/lib/cmake/Qt6HostInfo"
+  ]
+  ++ lib.optional (qttranslations != null && !isCrossBuild) "-DINSTALL_TRANSLATIONSDIR=${qttranslations}/translations";
+
+  env.NIX_CFLAGS_COMPILE = "-DNIXPKGS_QT_PLUGIN_PREFIX=\"${qtPluginPrefix}\"";
+
+  outputs = [ "out" "dev" ];
+  separateDebugInfo = true;
+
+  moveToDev = false;
+
+  postFixup = ''
+    moveToOutput      "mkspecs/modules" "$dev"
+    fixQtModulePaths  "$dev/mkspecs/modules"
+    fixQtBuiltinPaths "$out" '*.pr?'
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+
+    # FIXME: not sure why this isn't added automatically?
+    patchelf --add-rpath "${libmysqlclient}/lib/mariadb" $out/${qtPluginPrefix}/sqldrivers/libqsqlmysql.so
+  '';
+
+  dontWrapQtApps = true;
+
+  setupHook = ../../hooks/qtbase-setup-hook.sh;
+
+  meta = with lib; {
+    homepage = "https://www.qt.io/";
+    description = "Cross-platform application framework for C++";
+    license = with licenses; [ fdl13Plus gpl2Plus lgpl21Plus lgpl3Plus ];
+    maintainers = with maintainers; [ milahu nickcao LunNova ];
+    platforms = platforms.unix ++ platforms.windows;
+  };
+}
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/derive-plugin-load-path-from-PATH.patch b/pkgs/development/libraries/qt-6/modules/qtbase/derive-plugin-load-path-from-PATH.patch
new file mode 100644
index 000000000000..447d01257783
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/derive-plugin-load-path-from-PATH.patch
@@ -0,0 +1,18 @@
+--- a/src/corelib/kernel/qcoreapplication.cpp
++++ b/src/corelib/kernel/qcoreapplication.cpp
+@@ -3038,6 +3038,15 @@ QStringList QCoreApplication::libraryPathsLocked()
+                 app_libpaths->append(installPathPlugins);
+         }
+ 
++        // Add library paths derived from PATH
++        const QStringList paths = QFile::decodeName(qgetenv("PATH")).split(QStringLiteral(":"));
++        const QString plugindir = QStringLiteral("../" NIXPKGS_QT_PLUGIN_PREFIX);
++        for (const QString &path: paths) {
++            if (!path.isEmpty()) {
++                app_libpaths->append(QDir::cleanPath(path + QDir::separator() + plugindir));
++            }
++        }
++
+         // If QCoreApplication is not yet instantiated,
+         // make sure we add the application path when we construct the QCoreApplication
+         if (self) self->d_func()->appendApplicationPathToLibraryPaths();
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/find-qmlimportscanner.patch b/pkgs/development/libraries/qt-6/modules/qtbase/find-qmlimportscanner.patch
new file mode 100644
index 000000000000..bde2c940d682
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/find-qmlimportscanner.patch
@@ -0,0 +1,13 @@
+--- a/src/tools/macdeployqt/shared/shared.cpp
++++ b/src/tools/macdeployqt/shared/shared.cpp
+@@ -1280,6 +1280,10 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
+     if (!QFile::exists(qmlImportScannerPath))
+         qmlImportScannerPath = QCoreApplication::applicationDirPath() + "/qmlimportscanner";
+ 
++    // Fallback: Pass qml import scanner via environment variable
++    if (!QFile::exists(qmlImportScannerPath))
++        qmlImportScannerPath = ::qgetenv("NIX_QMLIMPORTSCANNER");
++
+     // Verify that we found a qmlimportscanner binary
+     if (!QFile::exists(qmlImportScannerPath)) {
+         LogError() << "qmlimportscanner not found at" << qmlImportScannerPath;
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/no-sbom.patch b/pkgs/development/libraries/qt-6/modules/qtbase/no-sbom.patch
new file mode 100644
index 000000000000..f0822bac3ced
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/no-sbom.patch
@@ -0,0 +1,11 @@
+--- a/cmake/QtBuildOptionsHelpers.cmake
++++ b/cmake/QtBuildOptionsHelpers.cmake
+@@ -345,7 +345,7 @@ macro(qt_internal_setup_sbom)
+     qt_internal_compute_sbom_default(_qt_generate_sbom_default)
+ 
+     option(QT_GENERATE_SBOM "Generate SBOM documents in SPDX v2.3 tag:value format."
+-        "${_qt_generate_sbom_default}")
++        OFF)
+ 
+     option(QT_SBOM_GENERATE_JSON
+         "Generate SBOM documents in SPDX v2.3 JSON format if dependencies are available" ON)
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/qmake-always-use-libname.patch b/pkgs/development/libraries/qt-6/modules/qtbase/qmake-always-use-libname.patch
new file mode 100644
index 000000000000..d1d91c39f4d7
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/qmake-always-use-libname.patch
@@ -0,0 +1,28 @@
+--- a/cmake/QtFinishPrlFile.cmake
++++ b/cmake/QtFinishPrlFile.cmake
+@@ -69,9 +69,10 @@ foreach(line ${lines})
+                         endif()
+                         list(APPEND adjusted_libs "-framework" "${CMAKE_MATCH_1}")
+                     else()
+-                        # Not a framework, transform the Qt module into relocatable relative path.
+-                        qt_strip_library_version_suffix(relative_lib "${relative_lib}")
+-                        list(APPEND adjusted_libs "$$[QT_INSTALL_LIBS]/${relative_lib}")
++                        # Not a framework, extract the library name and prepend an -l to make
++                        # it relocatable.
++                        qt_transform_absolute_library_paths_to_link_flags(lib_with_link_flag "${lib}")
++                        list(APPEND adjusted_libs "${lib_with_link_flag}")
+                     endif()
+                 endif()
+             else()
+--- a/cmake/QtGenerateLibHelpers.cmake
++++ b/cmake/QtGenerateLibHelpers.cmake
+@@ -82,9 +82,6 @@ function(qt_transform_absolute_library_paths_to_link_flags out_var library_path_
+                 # If library_path isn't in default link directories, we should add it to link flags.
+                 # But we shouldn't add it duplicately.
+                 list(FIND IMPLICIT_LINK_DIRECTORIES_LOWER "${dir_lower}" index)
+-                if(index EQUAL -1 AND NOT "-L\"${dir}\"" IN_LIST out_list)
+-                    list(APPEND out_list "-L\"${dir}\"")
+-                endif()
+             endif()
+             list(APPEND out_list "${lib_name_with_link_flag}")
+         else()
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/qmake-fix-includedir.patch b/pkgs/development/libraries/qt-6/modules/qtbase/qmake-fix-includedir.patch
new file mode 100644
index 000000000000..3cb9a9ce85e6
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/qmake-fix-includedir.patch
@@ -0,0 +1,12 @@
+--- a/qmake/generators/makefile.cpp
++++ b/qmake/generators/makefile.cpp
+@@ -3412,8 +3412,7 @@ MakefileGenerator::writePkgConfigFile()
+       << varGlue("QMAKE_PKGCONFIG_CFLAGS", "", " ", " ")
+         //      << varGlue("DEFINES","-D"," -D"," ")
+          ;
+-    if (!project->values("QMAKE_DEFAULT_INCDIRS").contains(includeDir))
+-        t << "-I${includedir}";
++    t << "-I${includedir}";
+     if (target_mode == TARG_MAC_MODE && project->isActiveConfig("lib_bundle")
+         && libDir != QLatin1String("/Library/Frameworks")) {
+             t << " -F${libdir}";
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/qmlimportscanner-import-path.patch b/pkgs/development/libraries/qt-6/modules/qtbase/qmlimportscanner-import-path.patch
new file mode 100644
index 000000000000..e99dd5a90363
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/qmlimportscanner-import-path.patch
@@ -0,0 +1,16 @@
+--- a/src/tools/macdeployqt/shared/shared.cpp
++++ b/src/tools/macdeployqt/shared/shared.cpp
+@@ -1300,6 +1300,13 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
+     argumentList.append( "-importPath");
+     argumentList.append(qmlImportsPath);
+ 
++    // In a modularized installation of qt as we have in Nix, instead, we will
++    // read the paths from the environment, as they are spread in multiple
++    // locations and normally set in the environment like this
++    auto envQmlImportPaths = ::qgetenv("QML2_IMPORT_PATH").split(':');
++    for (const QString &importPath : envQmlImportPaths)
++        argumentList << "-importPath" << importPath;
++
+     // run qmlimportscanner
+     QProcess qmlImportScanner;
+     qmlImportScanner.start(qmlImportScannerPath, argumentList);
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/skip-missing-qml-directory.patch b/pkgs/development/libraries/qt-6/modules/qtbase/skip-missing-qml-directory.patch
new file mode 100644
index 000000000000..bb6257ca31d7
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/skip-missing-qml-directory.patch
@@ -0,0 +1,17 @@
+--- a/src/tools/macdeployqt/shared/shared.cpp
++++ b/src/tools/macdeployqt/shared/shared.cpp
+@@ -1300,9 +1300,12 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
+     }
+     for (const QString &importPath : qmlImportPaths)
+         argumentList << "-importPath" << importPath;
++
+     QString qmlImportsPath = QLibraryInfo::path(QLibraryInfo::QmlImportsPath);
+-    argumentList.append( "-importPath");
+-    argumentList.append(qmlImportsPath);
++    if (QFile::exists(qmlImportsPath)) {
++        argumentList.append( "-importPath");
++        argumentList.append(qmlImportsPath);
++    }
+ 
+     // In a modularized installation of qt as we have in Nix, instead, we will
+     // read the paths from the environment, as they are spread in multiple
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/use-cmake-from-path.patch b/pkgs/development/libraries/qt-6/modules/qtbase/use-cmake-from-path.patch
new file mode 100644
index 000000000000..f439bf5d50e6
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/use-cmake-from-path.patch
@@ -0,0 +1,34 @@
+--- a/bin/qt-cmake-create.in
++++ b/bin/qt-cmake-create.in
+@@ -7,12 +7,7 @@ HELP_MESSAGE="Usage
+ script_dir_path=`dirname $0`
+ script_dir_path=`(cd "$script_dir_path"; /bin/pwd)`
+ 
+-# Try to use original cmake, otherwise to make it relocatable, use any cmake found in PATH.
+-original_cmake_path="@CMAKE_COMMAND@"
+-cmake_path=$original_cmake_path
+-if ! test -f "$cmake_path"; then
+-    cmake_path="cmake"
+-fi
++cmake_path="cmake"
+ 
+ if [ "$#" -gt 1 ]; then
+     echo "Invalid number of arguments"
+diff --git a/bin/qt-cmake.in b/bin/qt-cmake.in
+index f719257f602..571ffe788fa 100755
+--- a/bin/qt-cmake.in
++++ b/bin/qt-cmake.in
+@@ -4,12 +4,7 @@
+ script_dir_path=`dirname $0`
+ script_dir_path=`(cd "$script_dir_path"; /bin/pwd)`
+ 
+-# Try to use original cmake, otherwise to make it relocatable, use any cmake found in PATH.
+-original_cmake_path="@CMAKE_COMMAND@"
+-cmake_path=$original_cmake_path
+-if ! test -f "$cmake_path"; then
+-    cmake_path="cmake"
+-fi
++cmake_path="cmake"
+ 
+ toolchain_path="$script_dir_path/@__GlobalConfig_relative_path_from_bin_dir_to_cmake_config_dir@/qt.toolchain.cmake"
+ 
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
deleted file mode 100644
index 5ca2fb74b498..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ qtModule
-, qtbase
-, qtlanguageserver
-, qtshadertools
-, openssl
-, stdenv
-, lib
-, pkgsBuildBuild
-, fetchpatch2
-}:
-
-qtModule {
-  pname = "qtdeclarative";
-
-  propagatedBuildInputs = [ qtbase qtlanguageserver qtshadertools openssl ];
-  strictDeps = true;
-
-  patches = [
-    # prevent headaches from stale qmlcache data
-    ../patches/0001-qtdeclarative-disable-qml-disk-cache.patch
-    # add version specific QML import path
-    ../patches/0002-qtdeclarative-also-use-versioned-qml-paths.patch
-
-    # Backport patches for https://bugs.kde.org/show_bug.cgi?id=493116
-    # FIXME: remove for 6.8.1
-    (fetchpatch2 {
-      url = "https://github.com/qt/qtdeclarative/commit/3330731d0cb221477ab3d856db032126403ae6a0.patch";
-      hash = "sha256-XXXGJ7nVDpEG/6nr16L89J87tvutyc+YnQPQx9cRU+w=";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/qt/qtdeclarative/commit/2aefbca84d2f3dca2c2697f13710b6907c0c7e59.patch";
-      hash = "sha256-a/BX0gpW6juJbjDRo8OleMahOC6WWqreURmYZNiGm5c=";
-    })
-    # Backport patch to fix Kirigami applications crashing
-    # FIXME: remove for 6.8.1
-    (fetchpatch2 {
-      url = "https://github.com/qt/qtdeclarative/commit/0ae3697cf40bcd3ae1de20621abad17cf6c5f52d.patch";
-      hash = "sha256-YuTHqHCWOsqUOATfaAZRxPSwMsFNylxoqnqCeW5kPjs=";
-    })
-    # Backport patches to fix SDDM multi-screen issues
-    (fetchpatch2 {
-      url = "https://github.com/qt/qtdeclarative/commit/104b0d6e88ce6781c9d31cf0dd14dfe99988b789.patch";
-      hash = "sha256-fWjFvaSnDcqquqfNkwEIHlp2Cxmf4DmWmQyYhEj9Jbw=";
-    })
-    (fetchpatch2 {
-      url = "https://github.com/qt/qtdeclarative/commit/fbdbed919f59cc7b4520f5aab2149f4c99b63e24.patch";
-      excludes = [ "tests/auto/qml/qv4mm/tst_qv4mm.cpp" ];
-      hash = "sha256-YsB81v0apTK+GdzVa3oMe4akcz5sxuI3aUjCLu1bTJ8=";
-    })
-  ];
-
-  cmakeFlags = [
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
-    # for some reason doesn't get found automatically on Darwin
-    "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"
-  ]
-  # Conditional is required to prevent infinite recursion during a cross build
-  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
-  ];
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
new file mode 100644
index 000000000000..196f3d782fcd
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -0,0 +1,33 @@
+{ qtModule
+, qtbase
+, qtlanguageserver
+, qtshadertools
+, openssl
+, stdenv
+, lib
+, pkgsBuildBuild
+}:
+
+qtModule {
+  pname = "qtdeclarative";
+
+  propagatedBuildInputs = [ qtbase qtlanguageserver qtshadertools openssl ];
+  strictDeps = true;
+
+  patches = [
+    # prevent headaches from stale qmlcache data
+    ./disable-disk-cache.patch
+    # add version specific QML import path
+    ./use-versioned-import-path.patch
+  ];
+
+  cmakeFlags = [
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderTools"
+    # for some reason doesn't get found automatically on Darwin
+    "-DPython_EXECUTABLE=${lib.getExe pkgsBuildBuild.python3}"
+  ]
+  # Conditional is required to prevent infinite recursion during a cross build
+  ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    "-DQt6QmlTools_DIR=${pkgsBuildBuild.qt6.qtdeclarative}/lib/cmake/Qt6QmlTools"
+  ];
+}
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/disable-disk-cache.patch b/pkgs/development/libraries/qt-6/modules/qtdeclarative/disable-disk-cache.patch
new file mode 100644
index 000000000000..2c10263bdc84
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/disable-disk-cache.patch
@@ -0,0 +1,17 @@
+--- a/src/qml/jsruntime/qv4engine.cpp
++++ b/src/qml/jsruntime/qv4engine.cpp
+@@ -2208,13 +2208,7 @@ ExecutionEngine::DiskCacheOptions ExecutionEngine::diskCacheOptions() const
+ {
+     if (forceDiskCache())
+         return DiskCache::Enabled;
+-    if (disableDiskCache() || debugger())
+-        return DiskCache::Disabled;
+-    static const DiskCacheOptions options = qmlGetConfigOption<
+-            DiskCacheOptions, transFormDiskCache>("QML_DISK_CACHE");
+-    return hasPreview.loadAcquire()
+-            ? (options & ~DiskCacheOptions(DiskCache::Aot)) // Disable AOT if preview enabled
+-            : options;
++    return DiskCache::Disabled;
+ }
+ 
+ void ExecutionEngine::callInContext(QV4::Function *function, QObject *self,
diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/use-versioned-import-path.patch b/pkgs/development/libraries/qt-6/modules/qtdeclarative/use-versioned-import-path.patch
new file mode 100644
index 000000000000..7efd9c9cdb70
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/use-versioned-import-path.patch
@@ -0,0 +1,10 @@
+--- a/src/qml/qml/qqmlimport.cpp
++++ b/src/qml/qml/qqmlimport.cpp
+@@ -1520,6 +1520,7 @@ QQmlImportDatabase::QQmlImportDatabase(QQmlEngine *e)
+     // env import paths
+     addEnvImportPath("QML_IMPORT_PATH");
+     addEnvImportPath("QML2_IMPORT_PATH");
++    addEnvImportPath("NIXPKGS_QT6_QML_IMPORT_PATH");
+ 
+     addImportPath(QStringLiteral("qrc:/qt/qml"));
+     addImportPath(QStringLiteral("qrc:/qt-project.org/imports"));
diff --git a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
index 80eef148701a..36fe1962983d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
@@ -5,13 +5,13 @@
 
 qtModule rec {
   pname = "qtmqtt";
-  version = "6.8.0";
+  version = "6.8.1";
 
   src = fetchFromGitHub {
     owner = "qt";
     repo = "qtmqtt";
     rev = "v${version}";
-    hash = "sha256-WvqBEq7Zv1CONMMuDHdj8/nJHoY4y7ysrqliTZHi7x8=";
+    hash = "sha256-PmIs+06DjPTbVTNfnl4N/F6sL7qa/X58AvbyCxltAMw=";
   };
 
   propagatedBuildInputs = [ qtbase ];
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
deleted file mode 100644
index ae02112475f0..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ qtModule
-, lib
-, stdenv
-, qtbase
-, qtdeclarative
-, qtquick3d
-, qtshadertools
-, qtsvg
-, pkg-config
-, alsa-lib
-, gstreamer
-, gst-plugins-base
-, gst-plugins-good
-, gst-libav
-, gst-vaapi
-, ffmpeg
-, libva
-, libpulseaudio
-, wayland
-, libXrandr
-, elfutils
-, libunwind
-, orc
-, pkgsBuildBuild
-}:
-
-qtModule {
-  pname = "qtmultimedia";
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ffmpeg ]
-    ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [ libunwind orc ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ libpulseaudio alsa-lib wayland libXrandr libva ]
-    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [ elfutils ];
-  propagatedBuildInputs = [ qtbase qtdeclarative qtsvg qtshadertools ]
-    ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [ qtquick3d ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi ];
-
-  patches = [
-    ../patches/fix-qtgui-include-incorrect-case.patch
-  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
-    ../patches/qtmultimedia-windows-no-uppercase-libs.patch
-    ../patches/qtmultimedia-windows-resolve-function-name.patch
-  ];
-
-  cmakeFlags = [
-    "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"
-    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin
-    "-include AudioToolbox/AudioToolbox.h";
-  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin
-    "-framework AudioToolbox";
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
new file mode 100644
index 000000000000..49cd63224819
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -0,0 +1,54 @@
+{ qtModule
+, lib
+, stdenv
+, qtbase
+, qtdeclarative
+, qtquick3d
+, qtshadertools
+, qtsvg
+, pkg-config
+, alsa-lib
+, gstreamer
+, gst-plugins-base
+, gst-plugins-good
+, gst-libav
+, gst-vaapi
+, ffmpeg
+, libva
+, libpulseaudio
+, wayland
+, libXrandr
+, elfutils
+, libunwind
+, orc
+, pkgsBuildBuild
+}:
+
+qtModule {
+  pname = "qtmultimedia";
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ ffmpeg ]
+    ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [ libunwind orc ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ libpulseaudio alsa-lib wayland libXrandr libva ]
+    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [ elfutils ];
+  propagatedBuildInputs = [ qtbase qtdeclarative qtsvg qtshadertools ]
+    ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [ qtquick3d ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi ];
+
+  patches = [
+    ./fix-qtgui-include-incorrect-case.patch
+  ] ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    ./windows-no-uppercase-libs.patch
+    ./windows-resolve-function-name.patch
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"
+    "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin
+    "-include AudioToolbox/AudioToolbox.h";
+  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin
+    "-framework AudioToolbox";
+}
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/fix-qtgui-include-incorrect-case.patch b/pkgs/development/libraries/qt-6/modules/qtmultimedia/fix-qtgui-include-incorrect-case.patch
new file mode 100644
index 000000000000..c67fde93498b
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/fix-qtgui-include-incorrect-case.patch
@@ -0,0 +1,11 @@
+--- a/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
++++ b/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
+@@ -7,7 +7,7 @@
+ #include <private/qmultimediautils_p.h>
+ #include <private/qwindowsmultimediautils_p.h>
+ #include <private/qvideoframe_p.h>
+-#include <qtgui/qscreen_platform.h>
++#include <QtGui/qscreen_platform.h>
+ #include "qvideoframe.h"
+ 
+ #include <qloggingcategory.h>
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-no-uppercase-libs.patch b/pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-no-uppercase-libs.patch
new file mode 100644
index 000000000000..06cead730f77
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-no-uppercase-libs.patch
@@ -0,0 +1,11 @@
+--- a/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
++++ b/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
+@@ -14,7 +14,7 @@
+ #include <qwaitcondition.h>
+ #include <qmutex.h>
+ 
+-#include "D3d11.h"
++#include "d3d11.h"
+ #include "dxgi1_2.h"
+ 
+ #include <system_error>
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-resolve-function-name.patch b/pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-resolve-function-name.patch
new file mode 100644
index 000000000000..56482b30652d
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/windows-resolve-function-name.patch
@@ -0,0 +1,28 @@
+--- a/src/plugins/multimedia/ffmpeg/qwincapturablewindows.cpp
++++ b/src/plugins/multimedia/ffmpeg/qwincapturablewindows.cpp
+@@ -42,11 +42,7 @@ static QString windowTitle(HWND hwnd) {
+     return QString::fromStdWString(buffer);
+ }
+ 
+-QList<QCapturableWindow> QWinCapturableWindows::windows() const
+-{
+-    QList<QCapturableWindow> result;
+-
+-    auto windowHandler = [](HWND hwnd, LPARAM lParam) {
++static int __stdcall windowHandler(HWND hwnd, LPARAM lParam) {
+         if (!canCaptureWindow(hwnd))
+             return TRUE; // Ignore window and continue enumerating
+ 
+@@ -58,7 +54,11 @@ QList<QCapturableWindow> QWinCapturableWindows::windows() const
+         windows.push_back(windowData.release()->create());
+ 
+         return TRUE;
+-    };
++}
++
++QList<QCapturableWindow> QWinCapturableWindows::windows() const
++{
++    QList<QCapturableWindow> result;
+ 
+     ::EnumWindows(windowHandler, reinterpret_cast<LPARAM>(&result));
+ 
diff --git a/pkgs/development/libraries/qt-6/modules/qttools.nix b/pkgs/development/libraries/qt-6/modules/qttools.nix
deleted file mode 100644
index f13500d65464..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qttools.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ qtModule
-, stdenv
-, lib
-, qtbase
-, qtdeclarative
-, cups
-, llvmPackages
-# clang-based c++ parser for qdoc and lupdate
-, withClang ? false
-}:
-
-qtModule {
-  pname = "qttools";
-  buildInputs = lib.optionals withClang [
-    llvmPackages.libclang
-    llvmPackages.llvm
-  ];
-  propagatedBuildInputs = [ qtbase qtdeclarative ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
-  patches = [
-    ../patches/qttools-paths.patch
-  ];
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-DNIX_OUTPUT_OUT=\"${placeholder "out"}\""
-  ];
-  postPatch = ''
-    substituteInPlace \
-      src/qdoc/catch/CMakeLists.txt \
-      src/qdoc/catch_generators/CMakeLists.txt \
-      src/qdoc/catch_conversions/CMakeLists.txt \
-      --replace ''\'''${CMAKE_INSTALL_INCLUDEDIR}' "$out/include"
-  '';
-  postInstall = ''
-    mkdir -p "$dev"
-    ln -s "$out/bin" "$dev/bin"
-  '';
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qttools/default.nix b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
new file mode 100644
index 000000000000..ba7c421211fd
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qttools/default.nix
@@ -0,0 +1,37 @@
+{ qtModule
+, stdenv
+, lib
+, qtbase
+, qtdeclarative
+, cups
+, llvmPackages
+# clang-based c++ parser for qdoc and lupdate
+, withClang ? false
+}:
+
+qtModule {
+  pname = "qttools";
+  buildInputs = lib.optionals withClang [
+    llvmPackages.libclang
+    llvmPackages.llvm
+  ];
+  propagatedBuildInputs = [ qtbase qtdeclarative ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ cups ];
+  patches = [
+    ./paths.patch
+  ];
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-DNIX_OUTPUT_OUT=\"${placeholder "out"}\""
+  ];
+  postPatch = ''
+    substituteInPlace \
+      src/qdoc/catch/CMakeLists.txt \
+      src/qdoc/catch_generators/CMakeLists.txt \
+      src/qdoc/catch_conversions/CMakeLists.txt \
+      --replace ''\'''${CMAKE_INSTALL_INCLUDEDIR}' "$out/include"
+  '';
+  postInstall = ''
+    mkdir -p "$dev"
+    ln -s "$out/bin" "$dev/bin"
+  '';
+}
diff --git a/pkgs/development/libraries/qt-6/modules/qttools/paths.patch b/pkgs/development/libraries/qt-6/modules/qttools/paths.patch
new file mode 100644
index 000000000000..ec306ecc480a
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qttools/paths.patch
@@ -0,0 +1,25 @@
+--- a/src/linguist/shared/runqttool.cpp
++++ b/src/linguist/shared/runqttool.cpp
+@@ -20,9 +20,21 @@ class FMT {
+     Q_DECLARE_TR_FUNCTIONS(Linguist)
+ };
+
++static QString qtBasePath(QLibraryInfo::LibraryPath location)
++{
++  switch (location) {
++    case QLibraryInfo::BinariesPath:
++      return QLatin1String(NIX_OUTPUT_OUT) + QLatin1String("/bin");
++    case QLibraryInfo::LibraryExecutablesPath:
++      return QLatin1String(NIX_OUTPUT_OUT) + QLatin1String("/libexec");
++    default:
++      return QLibraryInfo::path(location);
++  }
++}
++
+ static QString qtToolFilePath(const QString &toolName, QLibraryInfo::LibraryPath location)
+ {
+-    QString filePath = QLibraryInfo::path(location) + QLatin1Char('/') + toolName;
++    QString filePath = qtBasePath(location) + QLatin1Char('/') + toolName;
+ #ifdef Q_OS_WIN
+     filePath.append(QLatin1String(".exe"));
+ #endif
diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index d3d55685f5fb..aab08733bbf1 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -6,6 +6,7 @@
 , wayland-scanner
 , pkg-config
 , libdrm
+, fetchpatch2
 }:
 
 qtModule {
@@ -18,6 +19,15 @@ qtModule {
   buildInputs = [ wayland libdrm ];
   nativeBuildInputs = [ pkg-config ];
 
+  patches = [
+    # backport fix for crashes when hotplugging a graphics tablet, as recommended by upstream
+    # FIXME: remove in 6.8.2
+    (fetchpatch2 {
+      url = "https://invent.kde.org/qt/qt/qtwayland/-/commit/24002ac6cbd01dbde4944b63c1f7c87ed2bd72b5.patch";
+      hash = "sha256-Lz4Gv6FLhFGv7dVpqqcss6/w5jsGA8SKaNeWMHT0A/A=";
+    })
+  ];
+
   # Replace vendored wayland.xml with our matching version
   # FIXME: remove when upstream updates past 1.23
   postPatch = ''
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
deleted file mode 100644
index c97dd0377981..000000000000
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ /dev/null
@@ -1,271 +0,0 @@
-{ qtModule
-, qtdeclarative
-, qtwebchannel
-, qtpositioning
-, qtwebsockets
-, buildPackages
-, bison
-, coreutils
-, flex
-, git
-, gperf
-, ninja
-, pkg-config
-, python3
-, which
-, nodejs
-, xorg
-, libXcursor
-, libXScrnSaver
-, libXrandr
-, libXtst
-, libxshmfence
-, libXi
-, cups
-, fontconfig
-, freetype
-, harfbuzz
-, icu
-, dbus
-, libdrm
-, zlib
-, minizip
-, libjpeg
-, libpng
-, libtiff
-, libwebp
-, libopus
-, jsoncpp
-, protobuf
-, libvpx
-, srtp
-, snappy
-, nss
-, libevent
-, openssl
-, alsa-lib
-, pulseaudio
-, libcap
-, pciutils
-, systemd
-, pipewire
-, gn
-, ffmpeg
-, lib
-, stdenv
-, glib
-, libxml2
-, libxslt
-, lcms2
-, libkrb5
-, mesa
-, enableProprietaryCodecs ? true
-  # darwin
-, autoSignDarwinBinariesHook
-, bootstrap_cmds
-, cctools
-, xcbuild
-}:
-
-qtModule {
-  pname = "qtwebengine";
-  nativeBuildInputs = [
-    bison
-    coreutils
-    flex
-    git
-    gperf
-    ninja
-    pkg-config
-    (python3.withPackages (ps: with ps; [ html5lib ]))
-    which
-    gn
-    nodejs
-  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-    autoSignDarwinBinariesHook
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    bootstrap_cmds
-    cctools
-    xcbuild
-  ];
-  doCheck = true;
-  outputs = [ "out" "dev" ];
-
-  dontUseGnConfigure = true;
-
-  # ninja builds some components with -Wno-format,
-  # which cannot be set at the same time as -Wformat-security
-  hardeningDisable = [ "format" ];
-
-  patches = [
-    # Don't assume /usr/share/X11, and also respect the XKB_CONFIG_ROOT
-    # environment variable, since NixOS relies on it working.
-    # See https://github.com/NixOS/nixpkgs/issues/226484 for more context.
-    ../patches/qtwebengine-xkb-includes.patch
-
-    ../patches/qtwebengine-link-pulseaudio.patch
-
-    # Override locales install path so they go to QtWebEngine's $out
-    ../patches/qtwebengine-locales-path.patch
-  ];
-
-  postPatch = ''
-    # Patch Chromium build tools
-    (
-      cd src/3rdparty/chromium;
-
-      # Manually fix unsupported shebangs
-      substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
-        --replace "/usr/bin/env -S make -f" "/usr/bin/make -f" || true
-      substituteInPlace third_party/webgpu-cts/src/tools/run_deno \
-        --replace "/usr/bin/env -S deno" "/usr/bin/deno" || true
-      patchShebangs .
-    )
-
-    substituteInPlace cmake/Functions.cmake \
-      --replace "/bin/bash" "${buildPackages.bash}/bin/bash"
-
-    # Patch library paths in sources
-    substituteInPlace src/core/web_engine_library_info.cpp \
-      --replace "QLibraryInfo::path(QLibraryInfo::DataPath)" "\"$out\"" \
-      --replace "QLibraryInfo::path(QLibraryInfo::TranslationsPath)" "\"$out/translations\"" \
-      --replace "QLibraryInfo::path(QLibraryInfo::LibraryExecutablesPath)" "\"$out/libexec\""
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
-      src/3rdparty/chromium/device/udev_linux/udev?_loader.cc
-
-    sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
-      src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace configure.cmake src/gn/CMakeLists.txt \
-      --replace "AppleClang" "Clang"
-    substituteInPlace cmake/Functions.cmake \
-      --replace "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
-  '';
-
-  cmakeFlags = [
-    "-DQT_FEATURE_qtpdf_build=ON"
-    "-DQT_FEATURE_qtpdf_widgets_build=ON"
-    "-DQT_FEATURE_qtpdf_quick_build=ON"
-    "-DQT_FEATURE_pdf_v8=ON"
-    "-DQT_FEATURE_pdf_xfa=ON"
-    "-DQT_FEATURE_pdf_xfa_bmp=ON"
-    "-DQT_FEATURE_pdf_xfa_gif=ON"
-    "-DQT_FEATURE_pdf_xfa_png=ON"
-    "-DQT_FEATURE_pdf_xfa_tiff=ON"
-    "-DQT_FEATURE_webengine_system_libevent=ON"
-    "-DQT_FEATURE_webengine_system_ffmpeg=ON"
-    # android only. https://bugreports.qt.io/browse/QTBUG-100293
-    # "-DQT_FEATURE_webengine_native_spellchecker=ON"
-    "-DQT_FEATURE_webengine_sanitizer=ON"
-    "-DQT_FEATURE_webengine_kerberos=ON"
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    "-DQT_FEATURE_webengine_system_libxml=ON"
-    "-DQT_FEATURE_webengine_webrtc_pipewire=ON"
-
-    # Appears not to work on some platforms
-    # https://github.com/Homebrew/homebrew-core/issues/104008
-    "-DQT_FEATURE_webengine_system_icu=ON"
-  ] ++ lib.optionals enableProprietaryCodecs [
-    "-DQT_FEATURE_webengine_proprietary_codecs=ON"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=11.0" # Per Qt 6’s deployment target (why doesn’t the hook work?)
-  ];
-
-  propagatedBuildInputs = [
-    qtdeclarative
-    qtwebchannel
-    qtwebsockets
-    qtpositioning
-
-    # Image formats
-    libjpeg
-    libpng
-    libtiff
-    libwebp
-
-    # Video formats
-    srtp
-    libvpx
-
-    # Audio formats
-    libopus
-
-    # Text rendering
-    harfbuzz
-
-    openssl
-    glib
-    libxslt
-    lcms2
-
-    libevent
-    ffmpeg
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    dbus
-    zlib
-    minizip
-    snappy
-    nss
-    protobuf
-    jsoncpp
-
-    icu
-    libxml2
-
-    # Audio formats
-    alsa-lib
-    pulseaudio
-
-    # Text rendering
-    fontconfig
-    freetype
-
-    libcap
-    pciutils
-
-    # X11 libs
-    xorg.xrandr
-    libXScrnSaver
-    libXcursor
-    libXrandr
-    xorg.libpciaccess
-    libXtst
-    xorg.libXcomposite
-    xorg.libXdamage
-    libdrm
-    xorg.libxkbfile
-    libxshmfence
-    libXi
-    xorg.libXext
-
-    # Pipewire
-    pipewire
-
-    libkrb5
-    mesa
-  ];
-
-  buildInputs = [
-    cups
-  ];
-
-  requiredSystemFeatures = [ "big-parallel" ];
-
-  preConfigure = ''
-    export NINJAFLAGS="-j$NIX_BUILD_CORES"
-  '';
-
-  # Debug info is too big to link with LTO.
-  separateDebugInfo = false;
-
-  meta = with lib; {
-    description = "Web engine based on the Chromium web browser";
-    platforms = [ "x86_64-darwin" "aarch64-darwin" "aarch64-linux" "armv7a-linux" "armv7l-linux" "x86_64-linux" ];
-    # This build takes a long time; particularly on slow architectures
-    # 1 hour on 32x3.6GHz -> maybe 12 hours on 4x2.4GHz
-    timeout = 24 * 3600;
-  };
-}
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
new file mode 100644
index 000000000000..8fe5a0b32ec6
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -0,0 +1,271 @@
+{ qtModule
+, qtdeclarative
+, qtwebchannel
+, qtpositioning
+, qtwebsockets
+, buildPackages
+, bison
+, coreutils
+, flex
+, git
+, gperf
+, ninja
+, pkg-config
+, python3
+, which
+, nodejs
+, xorg
+, libXcursor
+, libXScrnSaver
+, libXrandr
+, libXtst
+, libxshmfence
+, libXi
+, cups
+, fontconfig
+, freetype
+, harfbuzz
+, icu
+, dbus
+, libdrm
+, zlib
+, minizip
+, libjpeg
+, libpng
+, libtiff
+, libwebp
+, libopus
+, jsoncpp
+, protobuf
+, libvpx
+, srtp
+, snappy
+, nss
+, libevent
+, openssl
+, alsa-lib
+, pulseaudio
+, libcap
+, pciutils
+, systemd
+, pipewire
+, gn
+, ffmpeg
+, lib
+, stdenv
+, glib
+, libxml2
+, libxslt
+, lcms2
+, libkrb5
+, mesa
+, enableProprietaryCodecs ? true
+  # darwin
+, autoSignDarwinBinariesHook
+, bootstrap_cmds
+, cctools
+, xcbuild
+}:
+
+qtModule {
+  pname = "qtwebengine";
+  nativeBuildInputs = [
+    bison
+    coreutils
+    flex
+    git
+    gperf
+    ninja
+    pkg-config
+    (python3.withPackages (ps: with ps; [ html5lib ]))
+    which
+    gn
+    nodejs
+  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+    autoSignDarwinBinariesHook
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    bootstrap_cmds
+    cctools
+    xcbuild
+  ];
+  doCheck = true;
+  outputs = [ "out" "dev" ];
+
+  dontUseGnConfigure = true;
+
+  # ninja builds some components with -Wno-format,
+  # which cannot be set at the same time as -Wformat-security
+  hardeningDisable = [ "format" ];
+
+  patches = [
+    # Don't assume /usr/share/X11, and also respect the XKB_CONFIG_ROOT
+    # environment variable, since NixOS relies on it working.
+    # See https://github.com/NixOS/nixpkgs/issues/226484 for more context.
+    ./xkb-includes.patch
+
+    ./link-pulseaudio.patch
+
+    # Override locales install path so they go to QtWebEngine's $out
+    ./locales-path.patch
+  ];
+
+  postPatch = ''
+    # Patch Chromium build tools
+    (
+      cd src/3rdparty/chromium;
+
+      # Manually fix unsupported shebangs
+      substituteInPlace third_party/harfbuzz-ng/src/src/update-unicode-tables.make \
+        --replace "/usr/bin/env -S make -f" "/usr/bin/make -f" || true
+      substituteInPlace third_party/webgpu-cts/src/tools/run_deno \
+        --replace "/usr/bin/env -S deno" "/usr/bin/deno" || true
+      patchShebangs .
+    )
+
+    substituteInPlace cmake/Functions.cmake \
+      --replace "/bin/bash" "${buildPackages.bash}/bin/bash"
+
+    # Patch library paths in sources
+    substituteInPlace src/core/web_engine_library_info.cpp \
+      --replace "QLibraryInfo::path(QLibraryInfo::DataPath)" "\"$out\"" \
+      --replace "QLibraryInfo::path(QLibraryInfo::TranslationsPath)" "\"$out/translations\"" \
+      --replace "QLibraryInfo::path(QLibraryInfo::LibraryExecutablesPath)" "\"$out/libexec\""
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
+      src/3rdparty/chromium/device/udev_linux/udev?_loader.cc
+
+    sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
+      src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace configure.cmake src/gn/CMakeLists.txt \
+      --replace "AppleClang" "Clang"
+    substituteInPlace cmake/Functions.cmake \
+      --replace "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
+  '';
+
+  cmakeFlags = [
+    "-DQT_FEATURE_qtpdf_build=ON"
+    "-DQT_FEATURE_qtpdf_widgets_build=ON"
+    "-DQT_FEATURE_qtpdf_quick_build=ON"
+    "-DQT_FEATURE_pdf_v8=ON"
+    "-DQT_FEATURE_pdf_xfa=ON"
+    "-DQT_FEATURE_pdf_xfa_bmp=ON"
+    "-DQT_FEATURE_pdf_xfa_gif=ON"
+    "-DQT_FEATURE_pdf_xfa_png=ON"
+    "-DQT_FEATURE_pdf_xfa_tiff=ON"
+    "-DQT_FEATURE_webengine_system_libevent=ON"
+    "-DQT_FEATURE_webengine_system_ffmpeg=ON"
+    # android only. https://bugreports.qt.io/browse/QTBUG-100293
+    # "-DQT_FEATURE_webengine_native_spellchecker=ON"
+    "-DQT_FEATURE_webengine_sanitizer=ON"
+    "-DQT_FEATURE_webengine_kerberos=ON"
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "-DQT_FEATURE_webengine_system_libxml=ON"
+    "-DQT_FEATURE_webengine_webrtc_pipewire=ON"
+
+    # Appears not to work on some platforms
+    # https://github.com/Homebrew/homebrew-core/issues/104008
+    "-DQT_FEATURE_webengine_system_icu=ON"
+  ] ++ lib.optionals enableProprietaryCodecs [
+    "-DQT_FEATURE_webengine_proprietary_codecs=ON"
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCMAKE_OSX_DEPLOYMENT_TARGET=11.0" # Per Qt 6’s deployment target (why doesn’t the hook work?)
+  ];
+
+  propagatedBuildInputs = [
+    qtdeclarative
+    qtwebchannel
+    qtwebsockets
+    qtpositioning
+
+    # Image formats
+    libjpeg
+    libpng
+    libtiff
+    libwebp
+
+    # Video formats
+    srtp
+    libvpx
+
+    # Audio formats
+    libopus
+
+    # Text rendering
+    harfbuzz
+
+    openssl
+    glib
+    libxslt
+    lcms2
+
+    libevent
+    ffmpeg
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    dbus
+    zlib
+    minizip
+    snappy
+    nss
+    protobuf
+    jsoncpp
+
+    icu
+    libxml2
+
+    # Audio formats
+    alsa-lib
+    pulseaudio
+
+    # Text rendering
+    fontconfig
+    freetype
+
+    libcap
+    pciutils
+
+    # X11 libs
+    xorg.xrandr
+    libXScrnSaver
+    libXcursor
+    libXrandr
+    xorg.libpciaccess
+    libXtst
+    xorg.libXcomposite
+    xorg.libXdamage
+    libdrm
+    xorg.libxkbfile
+    libxshmfence
+    libXi
+    xorg.libXext
+
+    # Pipewire
+    pipewire
+
+    libkrb5
+    mesa
+  ];
+
+  buildInputs = [
+    cups
+  ];
+
+  requiredSystemFeatures = [ "big-parallel" ];
+
+  preConfigure = ''
+    export NINJAFLAGS="-j$NIX_BUILD_CORES"
+  '';
+
+  # Debug info is too big to link with LTO.
+  separateDebugInfo = false;
+
+  meta = with lib; {
+    description = "Web engine based on the Chromium web browser";
+    platforms = [ "x86_64-darwin" "aarch64-darwin" "aarch64-linux" "armv7a-linux" "armv7l-linux" "x86_64-linux" ];
+    # This build takes a long time; particularly on slow architectures
+    # 1 hour on 32x3.6GHz -> maybe 12 hours on 4x2.4GHz
+    timeout = 24 * 3600;
+  };
+}
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/link-pulseaudio.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/link-pulseaudio.patch
new file mode 100644
index 000000000000..7ee990f45ce7
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/link-pulseaudio.patch
@@ -0,0 +1,10 @@
+--- a/src/core/CMakeLists.txt
++++ b/src/core/CMakeLists.txt
+@@ -366,6 +366,7 @@ foreach(arch ${archs})
+             content_enable_legacy_ipc=true
+             enable_extensions_legacy_ipc=true
+             enable_bound_session_credentials=false
++            link_pulseaudio=true
+         )
+         extend_gn_list(gnArgArg
+             ARGS use_v8_context_snapshot v8_use_external_startup_data
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
new file mode 100644
index 000000000000..e2bf74980878
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/locales-path.patch
@@ -0,0 +1,29 @@
+--- a/src/core/api/CMakeLists.txt
++++ b/src/core/api/CMakeLists.txt
+@@ -190,7 +190,8 @@ if(QT_FEATURE_framework)
+ 
+ else()
+     install(FILES ${localeFiles}
+-        DESTINATION ${INSTALL_TRANSLATIONSDIR}/qtwebengine_locales
++        # Nixpkgs: INSTALL_TRANSLATIONSDIR points to Qt base translations store path
++        DESTINATION ${INSTALL_DATADIR}/qtwebengine_locales
+         CONFIGURATIONS ${config}
+     )
+     install(FILES ${resourceFiles}
+diff --git a/src/core/web_engine_library_info.cpp b/src/core/web_engine_library_info.cpp
+index c03c9a3b2..430fdfab2 100644
+--- a/src/core/web_engine_library_info.cpp
++++ b/src/core/web_engine_library_info.cpp
+@@ -203,7 +203,8 @@ QString localesPath()
+             candidatePaths << getResourcesPath(frameworkBundle()) % QDir::separator()
+                             % QLatin1String("qtwebengine_locales");
+ #endif
+-            candidatePaths << QLibraryInfo::path(QLibraryInfo::TranslationsPath) % QDir::separator()
++            // Nixpkgs: match the changes made in CMakeLists.txt
++            candidatePaths << QLibraryInfo::path(QLibraryInfo::DataPath) % QDir::separator()
+                             % QLatin1String("qtwebengine_locales");
+             candidatePaths << fallbackDir();
+         }
+-- 
+2.42.0
+
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/xkb-includes.patch b/pkgs/development/libraries/qt-6/modules/qtwebengine/xkb-includes.patch
new file mode 100644
index 000000000000..5056550ccecd
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/xkb-includes.patch
@@ -0,0 +1,12 @@
+--- a/src/3rdparty/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc	2023-04-19 21:58:29.127258300 +0900
++++ b/src/3rdparty/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc	2023-04-19 22:01:35.860196284 +0900
+@@ -637,8 +637,7 @@
+                           .variant = layout_variant.c_str(),
+                           .options = ""};
+   std::unique_ptr<xkb_context, XkbContextDeleter> context;
+-  context.reset(xkb_context_new(XKB_CONTEXT_NO_DEFAULT_INCLUDES));
+-  xkb_context_include_path_append(context.get(), "/usr/share/X11/xkb");
++  context.reset(xkb_context_new(XKB_CONTEXT_NO_FLAGS));
+   std::unique_ptr<xkb_keymap, XkbKeymapDeleter> keymap;
+   keymap.reset(xkb_keymap_new_from_names(context.get(), &names,
+                                          XKB_KEYMAP_COMPILE_NO_FLAGS));
diff --git a/pkgs/development/libraries/qt-6/patches/0001-qtbase-qmake-always-use-libname-instead-of-absolute-.patch b/pkgs/development/libraries/qt-6/patches/0001-qtbase-qmake-always-use-libname-instead-of-absolute-.patch
deleted file mode 100644
index 94ae308c1cfc..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0001-qtbase-qmake-always-use-libname-instead-of-absolute-.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/cmake/QtFinishPrlFile.cmake b/cmake/QtFinishPrlFile.cmake
-index 0cef22617c..232d92bc62 100644
---- a/cmake/QtFinishPrlFile.cmake
-+++ b/cmake/QtFinishPrlFile.cmake
-@@ -69,9 +69,10 @@ foreach(line ${lines})
-                         endif()
-                         list(APPEND adjusted_libs "-framework" "${CMAKE_MATCH_1}")
-                     else()
--                        # Not a framework, transform the Qt module into relocatable relative path.
--                        qt_strip_library_version_suffix(relative_lib "${relative_lib}")
--                        list(APPEND adjusted_libs "$$[QT_INSTALL_LIBS]/${relative_lib}")
-+                        # Not a framework, extract the library name and prepend an -l to make
-+                        # it relocatable.
-+                        qt_transform_absolute_library_paths_to_link_flags(lib_with_link_flag "${lib}")
-+                        list(APPEND adjusted_libs "${lib_with_link_flag}")
-                     endif()
-                 endif()
-             else()
-diff --git a/cmake/QtGenerateLibHelpers.cmake b/cmake/QtGenerateLibHelpers.cmake
-index 96675267d2..c9d4a69497 100644
---- a/cmake/QtGenerateLibHelpers.cmake
-+++ b/cmake/QtGenerateLibHelpers.cmake
-@@ -82,9 +82,6 @@ function(qt_transform_absolute_library_paths_to_link_flags out_var library_path_
-                 # If library_path isn't in default link directories, we should add it to link flags.
-                 # But we shouldn't add it duplicately.
-                 list(FIND IMPLICIT_LINK_DIRECTORIES_LOWER "${dir_lower}" index)
--                if(index EQUAL -1 AND NOT "-L\"${dir}\"" IN_LIST out_list)
--                    list(APPEND out_list "-L\"${dir}\"")
--                endif()
-             endif()
-             list(APPEND out_list "${lib_name_with_link_flag}")
-         else()
diff --git a/pkgs/development/libraries/qt-6/patches/0001-qtdeclarative-disable-qml-disk-cache.patch b/pkgs/development/libraries/qt-6/patches/0001-qtdeclarative-disable-qml-disk-cache.patch
deleted file mode 100644
index 9afcc8240ab3..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0001-qtdeclarative-disable-qml-disk-cache.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Nick Cao <nickcao@nichi.co>
-Date: Tue, 10 Oct 2023 11:12:27 -0400
-Subject: [PATCH] qtdeclarative: disable qml disk cache
-
----
- src/qml/jsruntime/qv4engine.cpp | 6 +-----
- 1 file changed, 1 insertion(+), 5 deletions(-)
-
-diff --git a/src/qml/jsruntime/qv4engine.cpp b/src/qml/jsruntime/qv4engine.cpp
-index 506b920142..3cadb4fe06 100644
---- a/src/qml/jsruntime/qv4engine.cpp
-+++ b/src/qml/jsruntime/qv4engine.cpp
-@@ -2202,11 +2202,7 @@ ExecutionEngine::DiskCacheOptions ExecutionEngine::diskCacheOptions() const
- {
-     if (forceDiskCache())
-         return DiskCache::Enabled;
--    if (disableDiskCache() || debugger())
--        return DiskCache::Disabled;
--    static const DiskCacheOptions options = qmlGetConfigOption<
--            DiskCacheOptions, transFormDiskCache>("QML_DISK_CACHE");
--    return options;
-+    return DiskCache::Disabled;
- }
- 
- void ExecutionEngine::callInContext(QV4::Function *function, QObject *self,
diff --git a/pkgs/development/libraries/qt-6/patches/0002-qtdeclarative-also-use-versioned-qml-paths.patch b/pkgs/development/libraries/qt-6/patches/0002-qtdeclarative-also-use-versioned-qml-paths.patch
deleted file mode 100644
index d857d7ac1bba..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0002-qtdeclarative-also-use-versioned-qml-paths.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Nick Cao <nickcao@nichi.co>
-Date: Wed, 7 Feb 2024 11:49:04 -0500
-Subject: [PATCH] qtdeclarative: also use versioned qml paths
-
----
- src/qml/qml/qqmlimport.cpp | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/src/qml/qml/qqmlimport.cpp b/src/qml/qml/qqmlimport.cpp
-index f9cc8da240..f8cb033be0 100644
---- a/src/qml/qml/qqmlimport.cpp
-+++ b/src/qml/qml/qqmlimport.cpp
-@@ -1520,6 +1520,7 @@ QQmlImportDatabase::QQmlImportDatabase(QQmlEngine *e)
-     // env import paths
-     addEnvImportPath("QML_IMPORT_PATH");
-     addEnvImportPath("QML2_IMPORT_PATH");
-+    addEnvImportPath("NIXPKGS_QT6_QML_IMPORT_PATH");
- 
-     addImportPath(QStringLiteral("qrc:/qt/qml"));
-     addImportPath(QStringLiteral("qrc:/qt-project.org/imports"));
diff --git a/pkgs/development/libraries/qt-6/patches/0003-qtbase-qmake-fix-includedir-in-generated-pkg-config.patch b/pkgs/development/libraries/qt-6/patches/0003-qtbase-qmake-fix-includedir-in-generated-pkg-config.patch
deleted file mode 100644
index f2f9425841a8..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0003-qtbase-qmake-fix-includedir-in-generated-pkg-config.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Nick Cao <nickcao@nichi.co>
-Date: Fri, 14 Apr 2023 09:34:46 +0800
-Subject: [PATCH] qtbase: qmake: fix includedir in generated pkg-config
-
----
- qmake/generators/makefile.cpp | 3 +--
- 1 file changed, 1 insertion(+), 2 deletions(-)
-
-diff --git a/qmake/generators/makefile.cpp b/qmake/generators/makefile.cpp
-index 482ef2e2697..49217e62cda 100644
---- a/qmake/generators/makefile.cpp
-+++ b/qmake/generators/makefile.cpp
-@@ -3412,8 +3412,7 @@ MakefileGenerator::writePkgConfigFile()
-       << varGlue("QMAKE_PKGCONFIG_CFLAGS", "", " ", " ")
-         //      << varGlue("DEFINES","-D"," -D"," ")
-          ;
--    if (!project->values("QMAKE_DEFAULT_INCDIRS").contains(includeDir))
--        t << "-I${includedir}";
-+    t << "-I${includedir}";
-     if (target_mode == TARG_MAC_MODE && project->isActiveConfig("lib_bundle")
-         && libDir != QLatin1String("/Library/Frameworks")) {
-             t << " -F${libdir}";
diff --git a/pkgs/development/libraries/qt-6/patches/0004-qtbase-qt-cmake-always-use-cmake-from-path.patch b/pkgs/development/libraries/qt-6/patches/0004-qtbase-qt-cmake-always-use-cmake-from-path.patch
deleted file mode 100644
index 56d19e0bb817..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0004-qtbase-qt-cmake-always-use-cmake-from-path.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Nick Cao <nickcao@nichi.co>
-Date: Wed, 12 Apr 2023 10:13:50 +0800
-Subject: [PATCH] qtbase: qt-cmake: always use cmake from path
-
-The generated qt-cmake scripts embeds the absolute path of cmake used
-during the build of qtbase, bloating the runtime closure of qtbase.
----
- bin/qt-cmake-create.in | 7 +------
- bin/qt-cmake.in        | 7 +------
- 2 files changed, 2 insertions(+), 12 deletions(-)
-
-diff --git a/bin/qt-cmake-create.in b/bin/qt-cmake-create.in
-index 7865d0fe91b..884dc4aba93 100755
---- a/bin/qt-cmake-create.in
-+++ b/bin/qt-cmake-create.in
-@@ -7,12 +7,7 @@ HELP_MESSAGE="Usage
- script_dir_path=`dirname $0`
- script_dir_path=`(cd "$script_dir_path"; /bin/pwd)`
- 
--# Try to use original cmake, otherwise to make it relocatable, use any cmake found in PATH.
--original_cmake_path="@CMAKE_COMMAND@"
--cmake_path=$original_cmake_path
--if ! test -f "$cmake_path"; then
--    cmake_path="cmake"
--fi
-+cmake_path="cmake"
- 
- if [ "$#" -gt 1 ]; then
-     echo "Invalid number of arguments"
-diff --git a/bin/qt-cmake.in b/bin/qt-cmake.in
-index f719257f602..571ffe788fa 100755
---- a/bin/qt-cmake.in
-+++ b/bin/qt-cmake.in
-@@ -4,12 +4,7 @@
- script_dir_path=`dirname $0`
- script_dir_path=`(cd "$script_dir_path"; /bin/pwd)`
- 
--# Try to use original cmake, otherwise to make it relocatable, use any cmake found in PATH.
--original_cmake_path="@CMAKE_COMMAND@"
--cmake_path=$original_cmake_path
--if ! test -f "$cmake_path"; then
--    cmake_path="cmake"
--fi
-+cmake_path="cmake"
- 
- toolchain_path="$script_dir_path/@__GlobalConfig_relative_path_from_bin_dir_to_cmake_config_dir@/qt.toolchain.cmake"
- 
diff --git a/pkgs/development/libraries/qt-6/patches/0005-qtbase-find-tools-in-PATH.patch b/pkgs/development/libraries/qt-6/patches/0005-qtbase-find-tools-in-PATH.patch
deleted file mode 100644
index df1b67654b61..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0005-qtbase-find-tools-in-PATH.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: rewine <luhongxu@deepin.org>
-Date: Wed, 29 Mar 2023 11:51:33 +0800
-Subject: [PATCH] qtbase: find tools in PATH
-
-1. find qt's tools in `QTTOOLSPATH` env
-   qt assumes that all components use the same install prefix
-   we can't get the real prefix for qttools when build qtbase
-   we will add /libexec to `QTTOOLSPATH` in qtToolsHook
-   find_path will also search in 'PATH' by default
-   see `CMAKE_FIND_USE_SYSTEM_ENVIRONMENT_PATH`
-
-2. disable tool_dependencies_enabled
-   We can guarantee the build order of qt components in nixpkgs
-   tools in qttools always build before qtdoc
-   qdoc_bin is not a build target now, since we find it in `QTTOOLSPATH`
----
- cmake/QtDocsHelpers.cmake | 11 ++++++++---
- 1 file changed, 8 insertions(+), 3 deletions(-)
-
-diff --git a/cmake/QtDocsHelpers.cmake b/cmake/QtDocsHelpers.cmake
-index 8b631e88ca5..922639a9985 100644
---- a/cmake/QtDocsHelpers.cmake
-+++ b/cmake/QtDocsHelpers.cmake
-@@ -72,9 +72,14 @@ function(qt_internal_add_docs)
-         set(doc_tools_libexec "${QT_BUILD_INTERNALS_RELOCATABLE_INSTALL_PREFIX}/${INSTALL_LIBEXECDIR}")
-     endif()
- 
--    set(qdoc_bin "${doc_tools_bin}/qdoc${CMAKE_EXECUTABLE_SUFFIX}")
--    set(qtattributionsscanner_bin "${doc_tools_libexec}/qtattributionsscanner${CMAKE_EXECUTABLE_SUFFIX}")
--    set(qhelpgenerator_bin "${doc_tools_libexec}/qhelpgenerator${CMAKE_EXECUTABLE_SUFFIX}")
-+    set(tool_dependencies_enabled FALSE)
-+
-+    find_path(qdoc_path name qdoc PATHS ENV QTTOOLSPATH)
-+    find_path(qtattributionsscanner_path name qtattributionsscanner PATHS ENV QTTOOLSPATH)
-+    find_path(qhelpgenerator_path name qhelpgenerator PATHS ENV QTTOOLSPATH)
-+    set(qdoc_bin "${qdoc_path}/qdoc${CMAKE_EXECUTABLE_SUFFIX}")
-+    set(qtattributionsscanner_bin "${qtattributionsscanner_path}/qtattributionsscanner${CMAKE_EXECUTABLE_SUFFIX}")
-+    set(qhelpgenerator_bin "${qhelpgenerator_path}/qhelpgenerator${CMAKE_EXECUTABLE_SUFFIX}")
- 
-     get_target_property(target_type ${target} TYPE)
-     if (NOT target_type STREQUAL "INTERFACE_LIBRARY")
diff --git a/pkgs/development/libraries/qt-6/patches/0006-qtbase-pass-to-qmlimportscanner-the-QML2_IMPORT_PATH.patch b/pkgs/development/libraries/qt-6/patches/0006-qtbase-pass-to-qmlimportscanner-the-QML2_IMPORT_PATH.patch
deleted file mode 100644
index de4c12ef0448..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0006-qtbase-pass-to-qmlimportscanner-the-QML2_IMPORT_PATH.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Nick Cao <nickcao@nichi.co>
-Date: Tue, 10 Oct 2023 10:12:56 -0400
-Subject: [PATCH] qtbase: pass to qmlimportscanner the QML2_IMPORT_PATH
-
----
- src/tools/macdeployqt/shared/shared.cpp | 7 +++++++
- 1 file changed, 7 insertions(+)
-
-diff --git a/src/tools/macdeployqt/shared/shared.cpp b/src/tools/macdeployqt/shared/shared.cpp
-index b7ee93f6fc1..57b68627eba 100644
---- a/src/tools/macdeployqt/shared/shared.cpp
-+++ b/src/tools/macdeployqt/shared/shared.cpp
-@@ -1300,6 +1300,13 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
-     argumentList.append( "-importPath");
-     argumentList.append(qmlImportsPath);
- 
-+    // In a modularized installation of qt as we have in Nix, instead, we will
-+    // read the paths from the environment, as they are spread in multiple
-+    // locations and normally set in the environment like this
-+    auto envQmlImportPaths = ::qgetenv("QML2_IMPORT_PATH").split(':');
-+    for (const QString &importPath : envQmlImportPaths)
-+        argumentList << "-importPath" << importPath;
-+
-     // run qmlimportscanner
-     QProcess qmlImportScanner;
-     qmlImportScanner.start(qmlImportScannerPath, argumentList);
diff --git a/pkgs/development/libraries/qt-6/patches/0007-qtbase-allow-translations-outside-prefix.patch b/pkgs/development/libraries/qt-6/patches/0007-qtbase-allow-translations-outside-prefix.patch
deleted file mode 100644
index c7c097cce359..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0007-qtbase-allow-translations-outside-prefix.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/cmake/QtBuildPathsHelpers.cmake b/cmake/QtBuildPathsHelpers.cmake
-index bf28d1e9ee..08e64a2092 100644
---- a/cmake/QtBuildPathsHelpers.cmake
-+++ b/cmake/QtBuildPathsHelpers.cmake
-@@ -140,7 +140,7 @@ function(qt_configure_process_path name default docstring)
-         set(new_value ".")
-     elseif(rel_path MATCHES "^\.\./")
-         # INSTALL_SYSCONFDIR is allowed to be outside the prefix.
--        if(NOT name STREQUAL "INSTALL_SYSCONFDIR")
-+        if(NOT (name STREQUAL "INSTALL_SYSCONFDIR" OR name STREQUAL "INSTALL_TRANSLATIONSDIR"))
-             message(FATAL_ERROR
-                 "Path component '${name}' is outside computed install prefix: ${rel_path} ")
-         endif()
diff --git a/pkgs/development/libraries/qt-6/patches/0008-qtbase-find-qmlimportscanner-in-macdeployqt-via-envi.patch b/pkgs/development/libraries/qt-6/patches/0008-qtbase-find-qmlimportscanner-in-macdeployqt-via-envi.patch
deleted file mode 100644
index 597dd7e6550d..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0008-qtbase-find-qmlimportscanner-in-macdeployqt-via-envi.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Juan=20Pedro=20Bol=C3=ADvar=20Puente?= <raskolnikov@gnu.org>
-Date: Wed, 9 Aug 2023 16:16:21 +0200
-Subject: [PATCH] qtbase: find qmlimportscanner in macdeployqt via environment
-
-The qmlimportscanner tool is provided by qtdeclarative. Because of the
-modularized installation in Nix, it can not be found via the usual
-mechanisms.  Also, hard-coding it like we do for Qt5 would also not
-work, as it would require making qtbase depend on qtdeclarative.
-
-Here we add an option to provide its location via the environment.
-While this means macdeployqt does not work out of the box, it provides
-a workaround for users.
----
- src/tools/macdeployqt/shared/shared.cpp | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/src/tools/macdeployqt/shared/shared.cpp b/src/tools/macdeployqt/shared/shared.cpp
-index 57b68627eba..2b972a76c49 100644
---- a/src/tools/macdeployqt/shared/shared.cpp
-+++ b/src/tools/macdeployqt/shared/shared.cpp
-@@ -1280,6 +1280,10 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
-     if (!QFile::exists(qmlImportScannerPath))
-         qmlImportScannerPath = QCoreApplication::applicationDirPath() + "/qmlimportscanner";
- 
-+    // Fallback: Pass qml import scanner via environment variable
-+    if (!QFile::exists(qmlImportScannerPath))
-+        qmlImportScannerPath = ::qgetenv("NIX_QMLIMPORTSCANNER");
-+
-     // Verify that we found a qmlimportscanner binary
-     if (!QFile::exists(qmlImportScannerPath)) {
-         LogError() << "qmlimportscanner not found at" << qmlImportScannerPath;
diff --git a/pkgs/development/libraries/qt-6/patches/0009-qtbase-check-in-the-QML-folder-of-this-library-does-.patch b/pkgs/development/libraries/qt-6/patches/0009-qtbase-check-in-the-QML-folder-of-this-library-does-.patch
deleted file mode 100644
index 890c68a97f77..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0009-qtbase-check-in-the-QML-folder-of-this-library-does-.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Nick Cao <nickcao@nichi.co>
-Date: Tue, 10 Oct 2023 10:17:00 -0400
-Subject: [PATCH] qtbase: check in the QML folder of this library does actually
- exist
-
-In a modularized installation, this folder will be the location where
-`qtbase` itself is installed, but `qtbase` does not have any QML
-code, and `qmlimportscanner` will complain that it does not exist.
----
- src/tools/macdeployqt/shared/shared.cpp | 7 +++++--
- 1 file changed, 5 insertions(+), 2 deletions(-)
-
-diff --git a/src/tools/macdeployqt/shared/shared.cpp b/src/tools/macdeployqt/shared/shared.cpp
-index 2b972a76c49..96c61b3824a 100644
---- a/src/tools/macdeployqt/shared/shared.cpp
-+++ b/src/tools/macdeployqt/shared/shared.cpp
-@@ -1300,9 +1300,12 @@ bool deployQmlImports(const QString &appBundlePath, DeploymentInfo deploymentInf
-     }
-     for (const QString &importPath : qmlImportPaths)
-         argumentList << "-importPath" << importPath;
-+
-     QString qmlImportsPath = QLibraryInfo::path(QLibraryInfo::QmlImportsPath);
--    argumentList.append( "-importPath");
--    argumentList.append(qmlImportsPath);
-+    if (QFile::exists(qmlImportsPath)) {
-+        argumentList.append( "-importPath");
-+        argumentList.append(qmlImportsPath);
-+    }
- 
-     // In a modularized installation of qt as we have in Nix, instead, we will
-     // read the paths from the environment, as they are spread in multiple
diff --git a/pkgs/development/libraries/qt-6/patches/0010-qtbase-derive-plugin-load-path-from-PATH.patch b/pkgs/development/libraries/qt-6/patches/0010-qtbase-derive-plugin-load-path-from-PATH.patch
deleted file mode 100644
index b950b7d4ac79..000000000000
--- a/pkgs/development/libraries/qt-6/patches/0010-qtbase-derive-plugin-load-path-from-PATH.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Milan=20P=C3=A4ssler?= <me@pbb.lc>
-Date: Sun, 10 May 2020 12:47:28 +0200
-Subject: [PATCH] qtbase: derive plugin load path from PATH
-
----
- src/corelib/kernel/qcoreapplication.cpp | 9 +++++++++
- 1 file changed, 9 insertions(+)
-
-diff --git a/src/corelib/kernel/qcoreapplication.cpp b/src/corelib/kernel/qcoreapplication.cpp
-index 1ce2642cf2d..48fd91a0d7f 100644
---- a/src/corelib/kernel/qcoreapplication.cpp
-+++ b/src/corelib/kernel/qcoreapplication.cpp
-@@ -3038,6 +3038,15 @@ QStringList QCoreApplication::libraryPathsLocked()
-                 app_libpaths->append(installPathPlugins);
-         }
- 
-+        // Add library paths derived from PATH
-+        const QStringList paths = QFile::decodeName(qgetenv("PATH")).split(QStringLiteral(":"));
-+        const QString plugindir = QStringLiteral("../" NIXPKGS_QT_PLUGIN_PREFIX);
-+        for (const QString &path: paths) {
-+            if (!path.isEmpty()) {
-+                app_libpaths->append(QDir::cleanPath(path + QDir::separator() + plugindir));
-+            }
-+        }
-+
-         // If QCoreApplication is not yet instantiated,
-         // make sure we add the application path when we construct the QCoreApplication
-         if (self) self->d_func()->appendApplicationPathToLibraryPaths();
diff --git a/pkgs/development/libraries/qt-6/patches/fix-qtgui-include-incorrect-case.patch b/pkgs/development/libraries/qt-6/patches/fix-qtgui-include-incorrect-case.patch
deleted file mode 100644
index 5540ed8d77da..000000000000
--- a/pkgs/development/libraries/qt-6/patches/fix-qtgui-include-incorrect-case.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp b/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
-index c90dabb53..12557976d 100644
---- a/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
-+++ b/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
-@@ -7,7 +7,7 @@
- #include <private/qmultimediautils_p.h>
- #include <private/qwindowsmultimediautils_p.h>
- #include <private/qvideoframe_p.h>
--#include <qtgui/qscreen_platform.h>
-+#include <QtGui/qscreen_platform.h>
- #include "qvideoframe.h"
- 
- #include <qloggingcategory.h>
diff --git a/pkgs/development/libraries/qt-6/patches/qtmultimedia-windows-no-uppercase-libs.patch b/pkgs/development/libraries/qt-6/patches/qtmultimedia-windows-no-uppercase-libs.patch
deleted file mode 100644
index 05f009bacdad..000000000000
--- a/pkgs/development/libraries/qt-6/patches/qtmultimedia-windows-no-uppercase-libs.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp b/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
-index c0fbb53..3c82085 100644
---- a/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
-+++ b/src/plugins/multimedia/ffmpeg/qffmpegscreencapture_dxgi.cpp
-@@ -14,7 +14,7 @@
- #include <qwaitcondition.h>
- #include <qmutex.h>
- 
--#include "D3d11.h"
-+#include "d3d11.h"
- #include "dxgi1_2.h"
- 
- #include <system_error>
diff --git a/pkgs/development/libraries/qt-6/patches/qtmultimedia-windows-resolve-function-name.patch b/pkgs/development/libraries/qt-6/patches/qtmultimedia-windows-resolve-function-name.patch
deleted file mode 100644
index 681e36e0c513..000000000000
--- a/pkgs/development/libraries/qt-6/patches/qtmultimedia-windows-resolve-function-name.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/src/plugins/multimedia/ffmpeg/qwincapturablewindows.cpp b/src/plugins/multimedia/ffmpeg/qwincapturablewindows.cpp
-index aac77ae..71ffed6 100644
---- a/src/plugins/multimedia/ffmpeg/qwincapturablewindows.cpp
-+++ b/src/plugins/multimedia/ffmpeg/qwincapturablewindows.cpp
-@@ -42,11 +42,7 @@ static QString windowTitle(HWND hwnd) {
-     return QString::fromStdWString(buffer);
- }
- 
--QList<QCapturableWindow> QWinCapturableWindows::windows() const
--{
--    QList<QCapturableWindow> result;
--
--    auto windowHandler = [](HWND hwnd, LPARAM lParam) {
-+static int __stdcall windowHandler(HWND hwnd, LPARAM lParam) {
-         if (!canCaptureWindow(hwnd))
-             return TRUE; // Ignore window and continue enumerating
- 
-@@ -58,7 +54,11 @@ QList<QCapturableWindow> QWinCapturableWindows::windows() const
-         windows.push_back(windowData.release()->create());
- 
-         return TRUE;
--    };
-+}
-+
-+QList<QCapturableWindow> QWinCapturableWindows::windows() const
-+{
-+    QList<QCapturableWindow> result;
- 
-     ::EnumWindows(windowHandler, reinterpret_cast<LPARAM>(&result));
- 
diff --git a/pkgs/development/libraries/qt-6/patches/qttools-paths.patch b/pkgs/development/libraries/qt-6/patches/qttools-paths.patch
deleted file mode 100644
index 6e7b8488fa54..000000000000
--- a/pkgs/development/libraries/qt-6/patches/qttools-paths.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/src/linguist/shared/runqttool.cpp b/src/linguist/shared/runqttool.cpp
-index d355b9dc..94fef33f 100644
---- a/src/linguist/shared/runqttool.cpp
-+++ b/src/linguist/shared/runqttool.cpp
-@@ -20,9 +20,21 @@ class FMT {
-     Q_DECLARE_TR_FUNCTIONS(Linguist)
- };
-
-+static QString qtBasePath(QLibraryInfo::LibraryPath location)
-+{
-+  switch (location) {
-+    case QLibraryInfo::BinariesPath:
-+      return QLatin1String(NIX_OUTPUT_OUT) + QLatin1String("/bin");
-+    case QLibraryInfo::LibraryExecutablesPath:
-+      return QLatin1String(NIX_OUTPUT_OUT) + QLatin1String("/libexec");
-+    default:
-+      return QLibraryInfo::path(location);
-+  }
-+}
-+
- static QString qtToolFilePath(const QString &toolName, QLibraryInfo::LibraryPath location)
- {
--    QString filePath = QLibraryInfo::path(location) + QLatin1Char('/') + toolName;
-+    QString filePath = qtBasePath(location) + QLatin1Char('/') + toolName;
- #ifdef Q_OS_WIN
-     filePath.append(QLatin1String(".exe"));
- #endif
diff --git a/pkgs/development/libraries/qt-6/patches/qtwebengine-link-pulseaudio.patch b/pkgs/development/libraries/qt-6/patches/qtwebengine-link-pulseaudio.patch
deleted file mode 100644
index a48bb2c37eee..000000000000
--- a/pkgs/development/libraries/qt-6/patches/qtwebengine-link-pulseaudio.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/core/CMakeLists.txt b/src/core/CMakeLists.txt
-index de5222645..bddb2322a 100644
---- a/src/core/CMakeLists.txt
-+++ b/src/core/CMakeLists.txt
-@@ -366,6 +366,7 @@ foreach(arch ${archs})
-             content_enable_legacy_ipc=true
-             enable_extensions_legacy_ipc=true
-             enable_bound_session_credentials=false
-+            link_pulseaudio=true
-         )
-         extend_gn_list(gnArgArg
-             ARGS use_v8_context_snapshot v8_use_external_startup_data
diff --git a/pkgs/development/libraries/qt-6/patches/qtwebengine-locales-path.patch b/pkgs/development/libraries/qt-6/patches/qtwebengine-locales-path.patch
deleted file mode 100644
index fecdb93cd547..000000000000
--- a/pkgs/development/libraries/qt-6/patches/qtwebengine-locales-path.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 6f0068359f32d1e7ebaa32650c3b608c008a1127 Mon Sep 17 00:00:00 2001
-From: Nick Cao <nickcao@nichi.co>
-Date: Tue, 10 Oct 2023 11:46:28 -0400
-Subject: [PATCH 2/2] qtwebengine: fix path to locales
-
----
- src/core/api/CMakeLists.txt          | 3 ++-
- src/core/web_engine_library_info.cpp | 3 ++-
- 2 files changed, 4 insertions(+), 2 deletions(-)
-
-diff --git a/src/core/api/CMakeLists.txt b/src/core/api/CMakeLists.txt
-index a3cb53e17..fcb6d70c5 100644
---- a/src/core/api/CMakeLists.txt
-+++ b/src/core/api/CMakeLists.txt
-@@ -190,7 +190,8 @@ if(QT_FEATURE_framework)
- 
- else()
-     install(FILES ${localeFiles}
--        DESTINATION ${INSTALL_TRANSLATIONSDIR}/qtwebengine_locales
-+        # Nixpkgs: INSTALL_TRANSLATIONSDIR points to Qt base translations store path
-+        DESTINATION ${INSTALL_DATADIR}/qtwebengine_locales
-         CONFIGURATIONS ${config}
-     )
-     install(FILES ${resourceFiles}
-diff --git a/src/core/web_engine_library_info.cpp b/src/core/web_engine_library_info.cpp
-index c03c9a3b2..430fdfab2 100644
---- a/src/core/web_engine_library_info.cpp
-+++ b/src/core/web_engine_library_info.cpp
-@@ -203,7 +203,8 @@ QString localesPath()
-             candidatePaths << getResourcesPath(frameworkBundle()) % QDir::separator()
-                             % QLatin1String("qtwebengine_locales");
- #endif
--            candidatePaths << QLibraryInfo::path(QLibraryInfo::TranslationsPath) % QDir::separator()
-+            // Nixpkgs: match the changes made in CMakeLists.txt
-+            candidatePaths << QLibraryInfo::path(QLibraryInfo::DataPath) % QDir::separator()
-                             % QLatin1String("qtwebengine_locales");
-             candidatePaths << fallbackDir();
-         }
--- 
-2.42.0
-
diff --git a/pkgs/development/libraries/qt-6/patches/qtwebengine-xkb-includes.patch b/pkgs/development/libraries/qt-6/patches/qtwebengine-xkb-includes.patch
deleted file mode 100644
index 5056550ccecd..000000000000
--- a/pkgs/development/libraries/qt-6/patches/qtwebengine-xkb-includes.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/src/3rdparty/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc	2023-04-19 21:58:29.127258300 +0900
-+++ b/src/3rdparty/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc	2023-04-19 22:01:35.860196284 +0900
-@@ -637,8 +637,7 @@
-                           .variant = layout_variant.c_str(),
-                           .options = ""};
-   std::unique_ptr<xkb_context, XkbContextDeleter> context;
--  context.reset(xkb_context_new(XKB_CONTEXT_NO_DEFAULT_INCLUDES));
--  xkb_context_include_path_append(context.get(), "/usr/share/X11/xkb");
-+  context.reset(xkb_context_new(XKB_CONTEXT_NO_FLAGS));
-   std::unique_ptr<xkb_keymap, XkbKeymapDeleter> keymap;
-   keymap.reset(xkb_keymap_new_from_names(context.get(), &names,
-                                          XKB_KEYMAP_COMPILE_NO_FLAGS));
diff --git a/pkgs/development/libraries/qt-6/srcs.nix b/pkgs/development/libraries/qt-6/srcs.nix
index 1bf3d1a649c8..cc37e20647de 100644
--- a/pkgs/development/libraries/qt-6/srcs.nix
+++ b/pkgs/development/libraries/qt-6/srcs.nix
@@ -4,315 +4,315 @@
 
 {
   qt3d = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qt3d-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0zbv1j0i9bla73b4v15skjballff2l0lxgrdfhdkaz232ng9249s";
-      name = "qt3d-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qt3d-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0dj2gh6lrcy096g0f9cyawg16c7n46lqqn3bgicr5bbv3f3hdc08";
+      name = "qt3d-everywhere-src-6.8.1.tar.xz";
     };
   };
   qt5compat = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qt5compat-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0c2yhgsn63a5m0pxchmkkqfb7izllpr46srf2pndcsqbszyhb6rw";
-      name = "qt5compat-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qt5compat-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1z34289x0j40f3jylwz62aqqq21aqkvpz2wwibx330ydnj4c1j05";
+      name = "qt5compat-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtactiveqt = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtactiveqt-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0nycsn0yim01cvinfaljwmx8rllll6xw62cywqhbz61fqlsdy693";
-      name = "qtactiveqt-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtactiveqt-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1mwc5incb7hy33d0jskxl3yliw6jvgky8qxq9cgmplx5p7m48scj";
+      name = "qtactiveqt-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtbase = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtbase-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0x9wp9fd37ycpw73s03p01zi19l93xjp57vcvrrgh9xa20blib8v";
-      name = "qtbase-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtbase-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1bywb2nxdqdwnc68qvpaz0sq58lgw0mfl6041sy7kmrvxxi4bca0";
+      name = "qtbase-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtcharts = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtcharts-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0bqkbd31lxyqiw4nbwrach7hixg3q93v26di9hxb0s8s1nndl8qr";
-      name = "qtcharts-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtcharts-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0abxy1b42rzvg1yksbmzvdpapxdp8n37jclkv44gb3i4dvqs7pif";
+      name = "qtcharts-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtconnectivity = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtconnectivity-everywhere-src-6.8.0.tar.xz";
-      sha256 = "120pq8yvm4v72800cj0mm8069fiyan036arnc74zq1vmq1ngpgmv";
-      name = "qtconnectivity-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtconnectivity-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0724lq45jjw223n681rnrsjxh97jn5gi8ki7i03p3412mpkldzfc";
+      name = "qtconnectivity-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtdatavis3d = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtdatavis3d-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1zscaf1f4dfc5v8w8bivac5hnbq4j6j70vf78b5dcy5h2dfrdwim";
-      name = "qtdatavis3d-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtdatavis3d-everywhere-src-6.8.1.tar.xz";
+      sha256 = "03jba3d5arysrw1drz4a5kj2kjrb6lrwfrrhvgg3mamqdph8zrns";
+      name = "qtdatavis3d-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtdeclarative = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtdeclarative-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1hj4asdzkm78v0mfwyvh847j010mb43i3xx11nma66g989ms6h9v";
-      name = "qtdeclarative-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtdeclarative-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1z1rq2j4cwhz5wgibdb8a6xw339vs6d231b4vyqyvp3a3df5vlcm";
+      name = "qtdeclarative-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtdoc = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtdoc-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0mqjki77cbm14jxxh750p6h7kixkma1nsimdl97b4lslcrs3mj1x";
-      name = "qtdoc-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtdoc-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1ckvrpn32v20vd0m06s46vxcrhn8plq738bzahz9329rvdild9vh";
+      name = "qtdoc-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtgraphs = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtgraphs-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0hnb1nb8bdhjkrr3b64dk9wgkdgnrb8bxdafvizy2gsr0rd4m9ab";
-      name = "qtgraphs-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtgraphs-everywhere-src-6.8.1.tar.xz";
+      sha256 = "102asm1c2pmn3xb784l74qgafkl2yp5gh3ml59jkas4kd7gf6ihy";
+      name = "qtgraphs-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtgrpc = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtgrpc-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0zgli0y52n5ahiahkmr1439c5vmjjv69f1x6vw4jbhc3xkp4lnvx";
-      name = "qtgrpc-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtgrpc-everywhere-src-6.8.1.tar.xz";
+      sha256 = "102y1gs7r9097cvym8zds03cj8ffs8hc8mza5bsfa4mhjrq5qqdi";
+      name = "qtgrpc-everywhere-src-6.8.1.tar.xz";
     };
   };
   qthttpserver = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qthttpserver-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0zvrmqdch8mgpz3xbql3qy6zivyg8f0h10h86di90p1ssb40ihw1";
-      name = "qthttpserver-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qthttpserver-everywhere-src-6.8.1.tar.xz";
+      sha256 = "09qbkg1lx0rdq6bjvlw5n61q8hawg1b4cd0y9p3v2nf3vl7vk32x";
+      name = "qthttpserver-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtimageformats = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtimageformats-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1m55966458jf5n7hciahzw8fdix3d2cf1w96qzmziqcigdazhnsr";
-      name = "qtimageformats-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtimageformats-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0dyj7n8dh8fawaxgxd537ifn4ppb6qwyndiy53vmz3x9ka8c530k";
+      name = "qtimageformats-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtlanguageserver = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtlanguageserver-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1vsw0q0pb7dbxhpg1df0bandfy7k62l68pi063fxpld4ihn1bxzv";
-      name = "qtlanguageserver-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtlanguageserver-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0zkdiqy26fji2mqh827m7xap5gv0xrn5nqihibim6aj3q4v98pl6";
+      name = "qtlanguageserver-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtlocation = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtlocation-everywhere-src-6.8.0.tar.xz";
-      sha256 = "181ijzpx4xav5j282w2ppa9g5wdc4z13q0r7269flrb9ngs8gi50";
-      name = "qtlocation-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtlocation-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1vsr9fpdsslz78fh6vb3qrqjgqip5s9amls99qfkm1xvp1gdnw4h";
+      name = "qtlocation-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtlottie = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtlottie-everywhere-src-6.8.0.tar.xz";
-      sha256 = "15kw2cgxqh8mhip0838yalbpfnp4pd000sdalgxvc53bd8wycsfb";
-      name = "qtlottie-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtlottie-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0jhpf3hmhzr0ns4qd0zsdblxadmparmcj6n24js95pxzzk2l8hw2";
+      name = "qtlottie-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtmultimedia = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtmultimedia-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1kfgfcnihn0rqnjdif4n0hd8j2p9xkbfy3a2m3gsfypscajnlxi8";
-      name = "qtmultimedia-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtmultimedia-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0lzrfg8vscjc3n79rlb0jm8pkb4r8xsa8m9clvqbgyls9w9qgykm";
+      name = "qtmultimedia-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtnetworkauth = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtnetworkauth-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0j6ch2p6c2b6akg0hq7iy96v118rypz77573bf4mvcy68ijmcpdr";
-      name = "qtnetworkauth-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtnetworkauth-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0920qx3zw0567la4wl1fx3z4qrs3pmlvsf14hbgvnpwwjax691hi";
+      name = "qtnetworkauth-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtpositioning = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtpositioning-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0fgbgsg1hnwnm7bbp0j41nlpmz9g65nwj48v2c8mjiq15cz4d0gc";
-      name = "qtpositioning-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtpositioning-everywhere-src-6.8.1.tar.xz";
+      sha256 = "13gpglkgacmpjikga5wsbvghnhvp7vzzizsvg2qvxm4i4liyf473";
+      name = "qtpositioning-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtquick3d = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtquick3d-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0gr2y030phghpniw7flr90f4kckiksq39y53dwddncysw970959y";
-      name = "qtquick3d-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtquick3d-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1rqcy8ds8kidccp193paklims7l1676kfskync5d9z4mdig38g9z";
+      name = "qtquick3d-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtquick3dphysics = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtquick3dphysics-everywhere-src-6.8.0.tar.xz";
-      sha256 = "07wmy546hwavbpy368pyk0qgj79sqykqkcsnmv802qp7kwi5rcqk";
-      name = "qtquick3dphysics-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtquick3dphysics-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0vhabyblidy7wf80jl27bq25rpq5f9pys8dj9bxj40rgazdqwbk5";
+      name = "qtquick3dphysics-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtquickeffectmaker = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtquickeffectmaker-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1x3lijsfd8pv74sgyjc7cj9s0c2q9bf49r44aa2d0zdjs3rxg8ca";
-      name = "qtquickeffectmaker-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtquickeffectmaker-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1xjizd15q2pgvaikw5vjkf2chvkdrfy3c66cfar91gba6l9xykrd";
+      name = "qtquickeffectmaker-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtquicktimeline = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtquicktimeline-everywhere-src-6.8.0.tar.xz";
-      sha256 = "020zv4fnx37k8nm0c462bk8r9ma7l6ivr8j7i82h6688v0ds81hi";
-      name = "qtquicktimeline-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtquicktimeline-everywhere-src-6.8.1.tar.xz";
+      sha256 = "18qjzvnhx24lhfp9fv53wq3jd4w1dqrzlg7v044cwyzx4y71kg7x";
+      name = "qtquicktimeline-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtremoteobjects = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtremoteobjects-everywhere-src-6.8.0.tar.xz";
-      sha256 = "123mkiak4xj05yg6sg86z1hixp8vycj0yks1fj1yk5lpdl65gpzi";
-      name = "qtremoteobjects-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtremoteobjects-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1y2riwh227s1krp4l96s8fy4lagmrqmc2ynxrz8p2jv10l7qgwky";
+      name = "qtremoteobjects-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtscxml = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtscxml-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0fxl6yc03z43x49nskm2r1wa7vq9zg6dv1hl74nipc21yi7amadv";
-      name = "qtscxml-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtscxml-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1mjgc49gr7fsgqm1m8h5xij7m7frs6ji5026j3dyvmmcrx26yh1g";
+      name = "qtscxml-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtsensors = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtsensors-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0yg6vn1yk4k962bff33pk9pjzyw3rskqcqfnadfvgyh5zb2l8dbj";
-      name = "qtsensors-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtsensors-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0l4p3lh5g8w2dymy7k661b4qz7kmpvv0xrw0gdj0rm2h91hrpx21";
+      name = "qtsensors-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtserialbus = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtserialbus-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1ynsy0xkjdp5d3rii0ch540n8cs07dzwd66cxw59gh9j92839676";
-      name = "qtserialbus-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtserialbus-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1nhmxm44achdagfqvzd39yjriqr1kpm9x7wfh6by4fjwxj98sy20";
+      name = "qtserialbus-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtserialport = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtserialport-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1hz7fynpa6z0x206g920xfk45hi74fahpcyha1f09cddrwpdfrvp";
-      name = "qtserialport-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtserialport-everywhere-src-6.8.1.tar.xz";
+      sha256 = "15c3jdncjvc172sqk7nbm4z8wc6pfbnv18gfwc1v0zbdq2jp53h9";
+      name = "qtserialport-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtshadertools = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtshadertools-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1jy4siv6ny9wgs5bcn19z05my9q8za0wi5lyngrlndw26k4jssa4";
-      name = "qtshadertools-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtshadertools-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0ij8khb8k9qzmvkn1g2ks90m175syw897a2bqx1q0fj76bb0rdsm";
+      name = "qtshadertools-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtspeech = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtspeech-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0rb52qbwjkxlncz28rcjapi059b8px3i5haq71gm7f1pph90l8vm";
-      name = "qtspeech-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtspeech-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1pxcw468f003qx645xv377rm55jkbqrddl49xg6b1c2pq4vgxidh";
+      name = "qtspeech-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtsvg = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtsvg-everywhere-src-6.8.0.tar.xz";
-      sha256 = "16b1ckqpfhzn9xaqbwz5gy4b0xavbpjxj4064ivq23sjbqymjyng";
-      name = "qtsvg-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtsvg-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1l0darn7apr142kzn4k9hm91f2dv4r27rms8gjm2ssz3jqsyf39x";
+      name = "qtsvg-everywhere-src-6.8.1.tar.xz";
     };
   };
   qttools = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qttools-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1xw1k7rnm2yylbj08p9a0w2ydfcfwa50qca3dv6cc0w54vc1aca0";
-      name = "qttools-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qttools-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0ba37hl5pp3zpf3n9vqsq4zrm75n2i8wdaam04d6if08pq4x8hwx";
+      name = "qttools-everywhere-src-6.8.1.tar.xz";
     };
   };
   qttranslations = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qttranslations-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1dkw8f3hcnmnnv0ia62i5189dcgjkpx7pkcal180rka3q9kjpgw4";
-      name = "qttranslations-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qttranslations-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0jjs0c1j62rlp4sv3b6lhr3xvsjw91vi1rbxh0xj8llix69n0nk3";
+      name = "qttranslations-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtvirtualkeyboard = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtvirtualkeyboard-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1q0cdmxm4j9w6lhm1k1ayjykknl6kmzr415qc14znr87ykbh4rcg";
-      name = "qtvirtualkeyboard-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtvirtualkeyboard-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0r52i57lfzy6yvjg9zhdppn1x8vhia61andnhlp77v4k82ya68hh";
+      name = "qtvirtualkeyboard-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtwayland = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtwayland-everywhere-src-6.8.0.tar.xz";
-      sha256 = "02h6lak0cp87b76474ifsm78vsx0gwfc2smnzg3g3srq2rcmhmqp";
-      name = "qtwayland-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtwayland-everywhere-src-6.8.1.tar.xz";
+      sha256 = "00x2xhlp3iyxvxkk9rl9wxa6lw7x727rq8sbpzw15p9d9vggn9i2";
+      name = "qtwayland-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtwebchannel = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtwebchannel-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1h30mzmhkbcjaj4wivway0ldrdidqyg2b79313v2m3capwjhs9fn";
-      name = "qtwebchannel-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtwebchannel-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0fknlmlaajrf7cmkk4wnswmr51zam0zh4id19n99wc18j5zry4vb";
+      name = "qtwebchannel-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtwebengine = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtwebengine-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0lklgz5i3ryl6d1ghy11rvmg9isbzvrvx007nwb4qqm89294b114";
-      name = "qtwebengine-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtwebengine-everywhere-src-6.8.1.tar.xz";
+      sha256 = "1g4imqhd3rnkq5sjjiapczlj5pl3p4yvcj8fhg751kzdr0xf1a0v";
+      name = "qtwebengine-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtwebsockets = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtwebsockets-everywhere-src-6.8.0.tar.xz";
-      sha256 = "0vxgbqxahay0gz5cv3fl075qw3flm3hgz1srhs4jl75p8rff0jy1";
-      name = "qtwebsockets-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtwebsockets-everywhere-src-6.8.1.tar.xz";
+      sha256 = "0gqy6kgixyvpwayldjwd072i3k48pz4sca84n31d3v8bfvldmkz4";
+      name = "qtwebsockets-everywhere-src-6.8.1.tar.xz";
     };
   };
   qtwebview = {
-    version = "6.8.0";
+    version = "6.8.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.8/6.8.0/submodules/qtwebview-everywhere-src-6.8.0.tar.xz";
-      sha256 = "1wvrq7lf688hqvq102kyvx7kqnixxp6w25cb6rvb2xiqb50rvf3w";
-      name = "qtwebview-everywhere-src-6.8.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.8/6.8.1/submodules/qtwebview-everywhere-src-6.8.1.tar.xz";
+      sha256 = "08lyas1zvc2yj8h7d75yf9n6jmjm0qvvlwaqjprhdyl4kjgc0szm";
+      name = "qtwebview-everywhere-src-6.8.1.tar.xz";
     };
   };
 }
