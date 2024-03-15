From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] deepin.dtk: move to libsForQt5.dtk
Date: Fri, 15 Mar 2024 08:30:32 +0000
Message-ID: <296102.patch.2bbbe4b2ba74@nixpkgs.nixlore.dev>
In-Reply-To: <296102@nixpkgs.nixlore.dev>
References: <296102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296102/commits/2bbbe4b2ba74f958603f790fa8878c24122213a1
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/deepin/default.nix              |  5 --
 .../deepin/library/dtkcommon/default.nix      | 31 -------
 .../deepin/library/dtkcore/default.nix        | 83 ------------------
 .../library/dtkcore/fix-pkgconfig-path.patch  | 14 ---
 .../deepin/library/dtkcore/fix-pri-path.patch | 17 ----
 .../deepin/library/dtkdeclarative/default.nix | 72 ---------------
 .../dtkdeclarative/fix-pkgconfig-path.patch   | 14 ---
 .../library/dtkdeclarative/fix-pri-path.patch | 15 ----
 .../deepin/library/dtkgui/default.nix         | 74 ----------------
 .../library/dtkgui/fix-pkgconfig-path.patch   | 16 ----
 .../deepin/library/dtkgui/fix-pri-path.patch  | 17 ----
 .../deepin/library/dtkwidget/default.nix      | 87 -------------------
 .../dtkwidget/fix-pkgconfig-path.patch        | 14 ---
 .../library/dtkwidget/fix-pri-path.patch      | 17 ----
 .../libraries/dtkcommon/default.nix           | 31 +++++++
 .../development/libraries/dtkcore/default.nix | 83 ++++++++++++++++++
 .../dtkcore/fix-pkgconfig-path.patch          | 14 +++
 .../libraries/dtkcore/fix-pri-path.patch      | 17 ++++
 .../libraries/dtkdeclarative/default.nix      | 72 +++++++++++++++
 .../dtkdeclarative/fix-pkgconfig-path.patch   | 14 +++
 .../dtkdeclarative/fix-pri-path.patch         | 15 ++++
 pkgs/development/libraries/dtkgui/default.nix | 74 ++++++++++++++++
 .../libraries/dtkgui/fix-pkgconfig-path.patch | 16 ++++
 .../libraries/dtkgui/fix-pri-path.patch       | 17 ++++
 .../libraries/dtkwidget/default.nix           | 87 +++++++++++++++++++
 .../dtkwidget/fix-pkgconfig-path.patch        | 14 +++
 .../libraries/dtkwidget/fix-pri-path.patch    | 17 ++++
 pkgs/top-level/qt5-packages.nix               | 10 +++
 28 files changed, 481 insertions(+), 476 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/library/dtkcommon/default.nix
 delete mode 100644 pkgs/desktops/deepin/library/dtkcore/default.nix
 delete mode 100644 pkgs/desktops/deepin/library/dtkcore/fix-pkgconfig-path.patch
 delete mode 100644 pkgs/desktops/deepin/library/dtkcore/fix-pri-path.patch
 delete mode 100644 pkgs/desktops/deepin/library/dtkdeclarative/default.nix
 delete mode 100644 pkgs/desktops/deepin/library/dtkdeclarative/fix-pkgconfig-path.patch
 delete mode 100644 pkgs/desktops/deepin/library/dtkdeclarative/fix-pri-path.patch
 delete mode 100644 pkgs/desktops/deepin/library/dtkgui/default.nix
 delete mode 100644 pkgs/desktops/deepin/library/dtkgui/fix-pkgconfig-path.patch
 delete mode 100644 pkgs/desktops/deepin/library/dtkgui/fix-pri-path.patch
 delete mode 100644 pkgs/desktops/deepin/library/dtkwidget/default.nix
 delete mode 100644 pkgs/desktops/deepin/library/dtkwidget/fix-pkgconfig-path.patch
 delete mode 100644 pkgs/desktops/deepin/library/dtkwidget/fix-pri-path.patch
 create mode 100644 pkgs/development/libraries/dtkcommon/default.nix
 create mode 100644 pkgs/development/libraries/dtkcore/default.nix
 create mode 100644 pkgs/development/libraries/dtkcore/fix-pkgconfig-path.patch
 create mode 100644 pkgs/development/libraries/dtkcore/fix-pri-path.patch
 create mode 100644 pkgs/development/libraries/dtkdeclarative/default.nix
 create mode 100644 pkgs/development/libraries/dtkdeclarative/fix-pkgconfig-path.patch
 create mode 100644 pkgs/development/libraries/dtkdeclarative/fix-pri-path.patch
 create mode 100644 pkgs/development/libraries/dtkgui/default.nix
 create mode 100644 pkgs/development/libraries/dtkgui/fix-pkgconfig-path.patch
 create mode 100644 pkgs/development/libraries/dtkgui/fix-pri-path.patch
 create mode 100644 pkgs/development/libraries/dtkwidget/default.nix
 create mode 100644 pkgs/development/libraries/dtkwidget/fix-pkgconfig-path.patch
 create mode 100644 pkgs/development/libraries/dtkwidget/fix-pri-path.patch

diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 2edf1359bee9..e281cf249d50 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -5,11 +5,6 @@ let
     inherit (self) callPackage;
   in {
     #### LIBRARIES
-    dtkcommon = callPackage ./library/dtkcommon { };
-    dtkcore = callPackage ./library/dtkcore { };
-    dtkgui = callPackage ./library/dtkgui { };
-    dtkwidget = callPackage ./library/dtkwidget { };
-    dtkdeclarative = callPackage ./library/dtkdeclarative { };
     deepin-pdfium = callPackage ./library/deepin-pdfium { };
     qt5platform-plugins = callPackage ./library/qt5platform-plugins { };
     qt5integration = callPackage ./library/qt5integration { };
diff --git a/pkgs/desktops/deepin/library/dtkcommon/default.nix b/pkgs/desktops/deepin/library/dtkcommon/default.nix
deleted file mode 100644
index 1a55d6855ec9..000000000000
--- a/pkgs/desktops/deepin/library/dtkcommon/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dtkcommon";
-  version = "5.6.21";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-wRTzgvtmbGJJaIwi1f5m98K2o6g7yZdnKYR1nsDDwk8=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  dontWrapQtApps = true;
-
-  meta = with lib; {
-    description = "A public project for building DTK Library";
-    homepage = "https://github.com/linuxdeepin/dtkcommon";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
-  };
-}
diff --git a/pkgs/desktops/deepin/library/dtkcore/default.nix b/pkgs/desktops/deepin/library/dtkcore/default.nix
deleted file mode 100644
index ba921fd6eef7..000000000000
--- a/pkgs/desktops/deepin/library/dtkcore/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-, pkg-config
-, qttools
-, doxygen
-, wrapQtAppsHook
-, qtbase
-, gsettings-qt
-, lshw
-, libuchardet
-, spdlog
-, dtkcommon
-, systemd
-, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dtkcore";
-  version = "5.6.22";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-W8uLNWC8bYzrKrX/hq9p1h66dWrxp4Vt+/27zDJeAS4=";
-  };
-
-  patches = [
-    ./fix-pkgconfig-path.patch
-    ./fix-pri-path.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-    doxygen
-    wrapQtAppsHook
-  ];
-
-  dontWrapQtApps = true;
-
-  buildInputs = [
-    qtbase
-    gsettings-qt
-    lshw
-    libuchardet
-    spdlog
-  ]
-  ++ lib.optional withSystemd systemd;
-
-  propagatedBuildInputs = [ dtkcommon ];
-
-  cmakeFlags = [
-    "-DDTK_VERSION=${version}"
-    "-DBUILD_DOCS=ON"
-    "-DBUILD_EXAMPLES=OFF"
-    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
-    "-DDSG_PREFIX_PATH='/run/current-system/sw'"
-    "-DMKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs/modules"
-    "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
-    "-DD_DSG_APP_DATA_FALLBACK=/var/dsg/appdata"
-    "-DBUILD_WITH_SYSTEMD=${if withSystemd then "ON" else "OFF"}"
-  ];
-
-  preConfigure = ''
-    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
-    # A workaround is to set QT_PLUGIN_PATH explicitly
-    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
-  '';
-
-  outputs = [ "out" "dev" "doc" ];
-
-  meta = with lib; {
-    description = "Deepin tool kit core library";
-    homepage = "https://github.com/linuxdeepin/dtkcore";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
-  };
-}
diff --git a/pkgs/desktops/deepin/library/dtkcore/fix-pkgconfig-path.patch b/pkgs/desktops/deepin/library/dtkcore/fix-pkgconfig-path.patch
deleted file mode 100644
index 570e34c06147..000000000000
--- a/pkgs/desktops/deepin/library/dtkcore/fix-pkgconfig-path.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/misc/dtkcore.pc.in b/misc/dtkcore.pc.in
-index 83eecb7..da24ce8 100644
---- a/misc/dtkcore.pc.in
-+++ b/misc/dtkcore.pc.in
-@@ -1,7 +1,7 @@
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
--libdir=${prefix}/@LIBRARY_INSTALL_DIR@
--includedir=${prefix}/@INCLUDE_INSTALL_DIR@
-+libdir=@LIBRARY_INSTALL_DIR@
-+includedir=@INCLUDE_INSTALL_DIR@
- 
- Name: dtk@DTK_VERSION_MAJOR@core
- Description: Deepin Tool Kit dtkcore header files
diff --git a/pkgs/desktops/deepin/library/dtkcore/fix-pri-path.patch b/pkgs/desktops/deepin/library/dtkcore/fix-pri-path.patch
deleted file mode 100644
index 19953ed1733d..000000000000
--- a/pkgs/desktops/deepin/library/dtkcore/fix-pri-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/misc/qt_lib_dtkcore.pri.in b/misc/qt_lib_dtkcore.pri.in
-index a331f52..ce01dc0 100644
---- a/misc/qt_lib_dtkcore.pri.in
-+++ b/misc/qt_lib_dtkcore.pri.in
-@@ -4,9 +4,9 @@ QT.dtkcore.MINOR_VERSION = @PROJECT_VERSION_MINOR@
- QT.dtkcore.PATCH_VERSION = @PROJECT_VERSION_PATCH@
- QT.dtkcore.name = dtkcore
- QT.dtkcore.module = dtk@DTK_VERSION_MAJOR@core
--QT.dtkcore.tools = @CMAKE_INSTALL_PREFIX@/@TOOL_INSTALL_DIR@
--QT.dtkcore.libs = @CMAKE_INSTALL_PREFIX@/@LIBRARY_INSTALL_DIR@
--QT.dtkcore.includes = @CMAKE_INSTALL_PREFIX@/@INCLUDE_INSTALL_DIR@
-+QT.dtkcore.tools = @TOOL_INSTALL_DIR@
-+QT.dtkcore.libs = @LIBRARY_INSTALL_DIR@
-+QT.dtkcore.includes = @INCLUDE_INSTALL_DIR@
- QT.dtkcore.frameworks =
- QT.dtkcore.depends = core dbus xml
- QT.dtkcore.module_config = v2 ltcg
diff --git a/pkgs/desktops/deepin/library/dtkdeclarative/default.nix b/pkgs/desktops/deepin/library/dtkdeclarative/default.nix
deleted file mode 100644
index b2df4d42790f..000000000000
--- a/pkgs/desktops/deepin/library/dtkdeclarative/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, cmake
-, pkg-config
-, qttools
-, doxygen
-, wrapQtAppsHook
-, qtbase
-, dtkgui
-, qtdeclarative
-, qtquickcontrols2
-, qtgraphicaleffects
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dtkdeclarative";
-  version = "5.6.24";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-bGy8e+JAyHiAwWvO5Xz1TubHUDP4i4nWUR4h5/appM0=";
-  };
-
-  patches = [
-    ./fix-pkgconfig-path.patch
-    ./fix-pri-path.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    doxygen
-    qttools
-    wrapQtAppsHook
-  ];
-
-  propagatedBuildInputs = [
-    dtkgui
-    qtdeclarative
-    qtquickcontrols2
-    qtgraphicaleffects
-  ];
-
-  cmakeFlags = [
-    "-DDTK_VERSION=${version}"
-    "-DBUILD_DOCS=ON"
-    "-DBUILD_EXAMPLES=ON"
-    "-DMKSPECS_INSTALL_DIR=${placeholder "dev"}/mkspecs/modules"
-    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
-    "-DQML_INSTALL_DIR=${placeholder "out"}/${qtbase.qtQmlPrefix}"
-  ];
-
-  preConfigure = ''
-    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
-    # A workaround is to set QT_PLUGIN_PATH explicitly
-    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
-    export QML2_IMPORT_PATH=${qtdeclarative.bin}/${qtbase.qtQmlPrefix}
-  '';
-
-  outputs = [ "out" "dev" "doc" ];
-
-  meta = with lib; {
-    description = "A widget development toolkit based on QtQuick/QtQml";
-    homepage = "https://github.com/linuxdeepin/dtkdeclarative";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
-  };
-}
diff --git a/pkgs/desktops/deepin/library/dtkdeclarative/fix-pkgconfig-path.patch b/pkgs/desktops/deepin/library/dtkdeclarative/fix-pkgconfig-path.patch
deleted file mode 100644
index e15ee2f7a0b8..000000000000
--- a/pkgs/desktops/deepin/library/dtkdeclarative/fix-pkgconfig-path.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/misc/dtkdeclarative.pc.in b/misc/dtkdeclarative.pc.in
-index dc3827f..fd0949e 100644
---- a/misc/dtkdeclarative.pc.in
-+++ b/misc/dtkdeclarative.pc.in
-@@ -1,7 +1,7 @@
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
--libdir=${prefix}/@LIB_INSTALL_DIR@
--includedir=${prefix}/@INCLUDE_INSTALL_DIR@
-+libdir=@LIB_INSTALL_DIR@
-+includedir=@INCLUDE_INSTALL_DIR@
- 
- Name: DtkDeclarative
- Description: Deepin Tool Kit DtkDeclarative header files
diff --git a/pkgs/desktops/deepin/library/dtkdeclarative/fix-pri-path.patch b/pkgs/desktops/deepin/library/dtkdeclarative/fix-pri-path.patch
deleted file mode 100644
index e622809c3936..000000000000
--- a/pkgs/desktops/deepin/library/dtkdeclarative/fix-pri-path.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/misc/qt_lib_dtkdeclarative.pri.in b/misc/qt_lib_dtkdeclarative.pri.in
-index 8797802..44e32a3 100644
---- a/misc/qt_lib_dtkdeclarative.pri.in
-+++ b/misc/qt_lib_dtkdeclarative.pri.in
-@@ -4,8 +4,8 @@ QT.dtkdeclarative.MINOR_VERSION = @PROJECT_VERSION_MINOR@
- QT.dtkdeclarative.PATCH_VERSION = @PROJECT_VERSION_PATCH@
- QT.dtkdeclarative.name = dtkdeclarative
- QT.dtkdeclarative.module = dtk@DTK_VERSION_MAJOR@declarative
--QT.dtkdeclarative.libs = @CMAKE_INSTALL_PREFIX@/@LIB_INSTALL_DIR@
--QT.dtkdeclarative.includes = @CMAKE_INSTALL_PREFIX@/@INCLUDE_INSTALL_DIR@
-+QT.dtkdeclarative.libs = @LIB_INSTALL_DIR@
-+QT.dtkdeclarative.includes = @INCLUDE_INSTALL_DIR@
- QT.dtkdeclarative.frameworks =
- QT.dtkdeclarative.depends = core dbus xml gui dtkcore dtkgui quick quick_private
- QT.dtkdeclarative.module_config = v2 ltcg
diff --git a/pkgs/desktops/deepin/library/dtkgui/default.nix b/pkgs/desktops/deepin/library/dtkgui/default.nix
deleted file mode 100644
index 9066a3298574..000000000000
--- a/pkgs/desktops/deepin/library/dtkgui/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, pkg-config
-, cmake
-, qttools
-, doxygen
-, wrapQtAppsHook
-, qtbase
-, dtkcore
-, qtimageformats
-, lxqt
-, librsvg
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dtkgui";
-  version = "5.6.22";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-h3DFG6FaJXP9o9u8R31MtX3Z1+P3DrNDT8Xbd8tlI4Y=";
-  };
-
-  patches = [
-    ./fix-pkgconfig-path.patch
-    ./fix-pri-path.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    doxygen
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    lxqt.libqtxdg
-    librsvg
-  ];
-
-  propagatedBuildInputs = [
-    dtkcore
-    qtimageformats
-  ];
-
-  cmakeFlags = [
-    "-DDTK_VERSION=${version}"
-    "-DBUILD_DOCS=ON"
-    "-DMKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs/modules"
-    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
-    "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
-  ];
-
-  preConfigure = ''
-    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
-    # A workaround is to set QT_PLUGIN_PATH explicitly
-    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
-  '';
-
-  outputs = [ "out" "dev" "doc" ];
-
-  meta = with lib; {
-    description = "Deepin Toolkit, gui module for DDE look and feel";
-    homepage = "https://github.com/linuxdeepin/dtkgui";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
-  };
-}
diff --git a/pkgs/desktops/deepin/library/dtkgui/fix-pkgconfig-path.patch b/pkgs/desktops/deepin/library/dtkgui/fix-pkgconfig-path.patch
deleted file mode 100644
index 1485baccc204..000000000000
--- a/pkgs/desktops/deepin/library/dtkgui/fix-pkgconfig-path.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/misc/dtkgui.pc.in b/misc/dtkgui.pc.in
-index 89fdbbf..ad817c4 100644
---- a/misc/dtkgui.pc.in
-+++ b/misc/dtkgui.pc.in
-@@ -1,8 +1,8 @@
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
--libdir=${prefix}/@LIBRARY_INSTALL_DIR@
--includedir=${prefix}/@INCLUDE_INSTALL_DIR@
--tooldir=${prefix}/@PACKAGE_TOOL_INSTALL_DIR@
-+libdir=@LIBRARY_INSTALL_DIR@
-+includedir=@INCLUDE_INSTALL_DIR@
-+tooldir=@PACKAGE_TOOL_INSTALL_DIR@
- 
- Name: dtk@DTK_VERSION_MAJOR@gui
- Description: Deepin Tool Kit dtkgui header files
diff --git a/pkgs/desktops/deepin/library/dtkgui/fix-pri-path.patch b/pkgs/desktops/deepin/library/dtkgui/fix-pri-path.patch
deleted file mode 100644
index b746d34b1c79..000000000000
--- a/pkgs/desktops/deepin/library/dtkgui/fix-pri-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/misc/qt_lib_dtkgui.pri.in b/misc/qt_lib_dtkgui.pri.in
-index 28308ee..9fb25e6 100644
---- a/misc/qt_lib_dtkgui.pri.in
-+++ b/misc/qt_lib_dtkgui.pri.in
-@@ -4,9 +4,9 @@ QT.dtkgui.MINOR_VERSION = @PROJECT_VERSION_MINOR@
- QT.dtkgui.PATCH_VERSION = @PROJECT_VERSION_PATCH@
- QT.dtkgui.name = dtkgui
- QT.dtkgui.module = dtk@DTK_VERSION_MAJOR@gui
--QT.dtkgui.tools = @CMAKE_INSTALL_PREFIX@/@TOOL_INSTALL_DIR@
--QT.dtkgui.libs = @CMAKE_INSTALL_PREFIX@/@LIBRARY_INSTALL_DIR@
--QT.dtkgui.includes = @CMAKE_INSTALL_PREFIX@/@INCLUDE_INSTALL_DIR@
-+QT.dtkgui.tools = @TOOL_INSTALL_DIR@
-+QT.dtkgui.libs = @LIBRARY_INSTALL_DIR@
-+QT.dtkgui.includes = @INCLUDE_INSTALL_DIR@
- QT.dtkgui.frameworks =
- QT.dtkgui.depends = core gui dtkcore gui_private dbus network
- QT.dtkgui.module_config = v2 internal_module ltcg
diff --git a/pkgs/desktops/deepin/library/dtkwidget/default.nix b/pkgs/desktops/deepin/library/dtkwidget/default.nix
deleted file mode 100644
index 59c1ae7be856..000000000000
--- a/pkgs/desktops/deepin/library/dtkwidget/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, fetchpatch
-, cmake
-, pkg-config
-, qttools
-, doxygen
-, wrapQtAppsHook
-, dtkgui
-, qtbase
-, qtmultimedia
-, qtsvg
-, qtx11extras
-, cups
-, gsettings-qt
-, libstartup_notification
-, xorg
-}:
-
-stdenv.mkDerivation rec {
-  pname = "dtkwidget";
-  version = "5.6.22";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-szy1gPm+PsiUXGvo5QuXKYMVPCcaqVX47iu48WXOjWU=";
-  };
-
-  patches = [
-    ./fix-pkgconfig-path.patch
-    ./fix-pri-path.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace src/widgets/dapplication.cpp \
-      --replace "auto dataDirs = DStandardPaths::standardLocations(QStandardPaths::GenericDataLocation);" \
-                "auto dataDirs = DStandardPaths::standardLocations(QStandardPaths::GenericDataLocation) << \"$out/share\";"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    doxygen
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtsvg
-    qtx11extras
-    cups
-    gsettings-qt
-    libstartup_notification
-    xorg.libXdmcp
-  ];
-
-  propagatedBuildInputs = [ dtkgui ];
-
-  cmakeFlags = [
-    "-DDTK_VERSION=${version}"
-    "-DBUILD_DOCS=ON"
-    "-DMKSPECS_INSTALL_DIR=${placeholder "dev"}/mkspecs/modules"
-    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
-    "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
-  ];
-
-  preConfigure = ''
-    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
-    # A workaround is to set QT_PLUGIN_PATH explicitly
-    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
-  '';
-
-  outputs = [ "out" "dev" "doc" ];
-
-  meta = with lib; {
-    description = "Deepin graphical user interface library";
-    homepage = "https://github.com/linuxdeepin/dtkwidget";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.linux;
-    maintainers = teams.deepin.members;
-  };
-}
diff --git a/pkgs/desktops/deepin/library/dtkwidget/fix-pkgconfig-path.patch b/pkgs/desktops/deepin/library/dtkwidget/fix-pkgconfig-path.patch
deleted file mode 100644
index df4452259580..000000000000
--- a/pkgs/desktops/deepin/library/dtkwidget/fix-pkgconfig-path.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/misc/DtkWidget.pc.in b/misc/DtkWidget.pc.in
-index 3c610669..b6ed04ca 100644
---- a/misc/DtkWidget.pc.in
-+++ b/misc/DtkWidget.pc.in
-@@ -1,7 +1,7 @@
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
--libdir=${prefix}/@LIBRARY_INSTALL_DIR@
--includedir=${prefix}/@INCLUDE_INSTALL_DIR@
-+libdir=@LIBRARY_INSTALL_DIR@
-+includedir=@INCLUDE_INSTALL_DIR@
- 
- Name: dtk@DTK_VERSION_MAJOR@widget
- Description: Deepin Tool Kit dtkwidget header files
diff --git a/pkgs/desktops/deepin/library/dtkwidget/fix-pri-path.patch b/pkgs/desktops/deepin/library/dtkwidget/fix-pri-path.patch
deleted file mode 100644
index cf2faac94855..000000000000
--- a/pkgs/desktops/deepin/library/dtkwidget/fix-pri-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/misc/qt_lib_DtkWidget.pri.in b/misc/qt_lib_DtkWidget.pri.in
-index 623878d3..561f5186 100644
---- a/misc/qt_lib_DtkWidget.pri.in
-+++ b/misc/qt_lib_DtkWidget.pri.in
-@@ -4,9 +4,9 @@ QT.dtkwidget.MINOR_VERSION = @PROJECT_VERSION_MINOR@
- QT.dtkwidget.PATCH_VERSION = @PROJECT_VERSION_PATCH@
- QT.dtkwidget.name = dtkwidget
- QT.dtkwidget.module = dtk@DTK_VERSION_MAJOR@widget
--QT.dtkwidget.tools = @CMAKE_INSTALL_PREFIX@/@TOOL_INSTALL_DIR@
--QT.dtkwidget.libs = @CMAKE_INSTALL_PREFIX@/@LIBRARY_INSTALL_DIR@
--QT.dtkwidget.includes = @CMAKE_INSTALL_PREFIX@/@INCLUDE_INSTALL_DIR@
-+QT.dtkwidget.tools = @TOOL_INSTALL_DIR@
-+QT.dtkwidget.libs = @LIBRARY_INSTALL_DIR@
-+QT.dtkwidget.includes = @INCLUDE_INSTALL_DIR@
- QT.dtkwidget.frameworks =
- QT.dtkwidget.depends = core gui dtkcore network concurrent dtkgui printsupport printsupport_private widgets widgets_private gui_private x11extras dbus
- QT.dtkwidget.module_config = v2 internal_module ltcg
diff --git a/pkgs/development/libraries/dtkcommon/default.nix b/pkgs/development/libraries/dtkcommon/default.nix
new file mode 100644
index 000000000000..1a55d6855ec9
--- /dev/null
+++ b/pkgs/development/libraries/dtkcommon/default.nix
@@ -0,0 +1,31 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dtkcommon";
+  version = "5.6.21";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    hash = "sha256-wRTzgvtmbGJJaIwi1f5m98K2o6g7yZdnKYR1nsDDwk8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = with lib; {
+    description = "A public project for building DTK Library";
+    homepage = "https://github.com/linuxdeepin/dtkcommon";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.deepin.members;
+  };
+}
diff --git a/pkgs/development/libraries/dtkcore/default.nix b/pkgs/development/libraries/dtkcore/default.nix
new file mode 100644
index 000000000000..ba921fd6eef7
--- /dev/null
+++ b/pkgs/development/libraries/dtkcore/default.nix
@@ -0,0 +1,83 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, qttools
+, doxygen
+, wrapQtAppsHook
+, qtbase
+, gsettings-qt
+, lshw
+, libuchardet
+, spdlog
+, dtkcommon
+, systemd
+, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dtkcore";
+  version = "5.6.22";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    hash = "sha256-W8uLNWC8bYzrKrX/hq9p1h66dWrxp4Vt+/27zDJeAS4=";
+  };
+
+  patches = [
+    ./fix-pkgconfig-path.patch
+    ./fix-pri-path.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qttools
+    doxygen
+    wrapQtAppsHook
+  ];
+
+  dontWrapQtApps = true;
+
+  buildInputs = [
+    qtbase
+    gsettings-qt
+    lshw
+    libuchardet
+    spdlog
+  ]
+  ++ lib.optional withSystemd systemd;
+
+  propagatedBuildInputs = [ dtkcommon ];
+
+  cmakeFlags = [
+    "-DDTK_VERSION=${version}"
+    "-DBUILD_DOCS=ON"
+    "-DBUILD_EXAMPLES=OFF"
+    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
+    "-DDSG_PREFIX_PATH='/run/current-system/sw'"
+    "-DMKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs/modules"
+    "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
+    "-DD_DSG_APP_DATA_FALLBACK=/var/dsg/appdata"
+    "-DBUILD_WITH_SYSTEMD=${if withSystemd then "ON" else "OFF"}"
+  ];
+
+  preConfigure = ''
+    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
+    # A workaround is to set QT_PLUGIN_PATH explicitly
+    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
+  '';
+
+  outputs = [ "out" "dev" "doc" ];
+
+  meta = with lib; {
+    description = "Deepin tool kit core library";
+    homepage = "https://github.com/linuxdeepin/dtkcore";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.deepin.members;
+  };
+}
diff --git a/pkgs/development/libraries/dtkcore/fix-pkgconfig-path.patch b/pkgs/development/libraries/dtkcore/fix-pkgconfig-path.patch
new file mode 100644
index 000000000000..570e34c06147
--- /dev/null
+++ b/pkgs/development/libraries/dtkcore/fix-pkgconfig-path.patch
@@ -0,0 +1,14 @@
+diff --git a/misc/dtkcore.pc.in b/misc/dtkcore.pc.in
+index 83eecb7..da24ce8 100644
+--- a/misc/dtkcore.pc.in
++++ b/misc/dtkcore.pc.in
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@LIBRARY_INSTALL_DIR@
+-includedir=${prefix}/@INCLUDE_INSTALL_DIR@
++libdir=@LIBRARY_INSTALL_DIR@
++includedir=@INCLUDE_INSTALL_DIR@
+ 
+ Name: dtk@DTK_VERSION_MAJOR@core
+ Description: Deepin Tool Kit dtkcore header files
diff --git a/pkgs/development/libraries/dtkcore/fix-pri-path.patch b/pkgs/development/libraries/dtkcore/fix-pri-path.patch
new file mode 100644
index 000000000000..19953ed1733d
--- /dev/null
+++ b/pkgs/development/libraries/dtkcore/fix-pri-path.patch
@@ -0,0 +1,17 @@
+diff --git a/misc/qt_lib_dtkcore.pri.in b/misc/qt_lib_dtkcore.pri.in
+index a331f52..ce01dc0 100644
+--- a/misc/qt_lib_dtkcore.pri.in
++++ b/misc/qt_lib_dtkcore.pri.in
+@@ -4,9 +4,9 @@ QT.dtkcore.MINOR_VERSION = @PROJECT_VERSION_MINOR@
+ QT.dtkcore.PATCH_VERSION = @PROJECT_VERSION_PATCH@
+ QT.dtkcore.name = dtkcore
+ QT.dtkcore.module = dtk@DTK_VERSION_MAJOR@core
+-QT.dtkcore.tools = @CMAKE_INSTALL_PREFIX@/@TOOL_INSTALL_DIR@
+-QT.dtkcore.libs = @CMAKE_INSTALL_PREFIX@/@LIBRARY_INSTALL_DIR@
+-QT.dtkcore.includes = @CMAKE_INSTALL_PREFIX@/@INCLUDE_INSTALL_DIR@
++QT.dtkcore.tools = @TOOL_INSTALL_DIR@
++QT.dtkcore.libs = @LIBRARY_INSTALL_DIR@
++QT.dtkcore.includes = @INCLUDE_INSTALL_DIR@
+ QT.dtkcore.frameworks =
+ QT.dtkcore.depends = core dbus xml
+ QT.dtkcore.module_config = v2 ltcg
diff --git a/pkgs/development/libraries/dtkdeclarative/default.nix b/pkgs/development/libraries/dtkdeclarative/default.nix
new file mode 100644
index 000000000000..b2df4d42790f
--- /dev/null
+++ b/pkgs/development/libraries/dtkdeclarative/default.nix
@@ -0,0 +1,72 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, pkg-config
+, qttools
+, doxygen
+, wrapQtAppsHook
+, qtbase
+, dtkgui
+, qtdeclarative
+, qtquickcontrols2
+, qtgraphicaleffects
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dtkdeclarative";
+  version = "5.6.24";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    hash = "sha256-bGy8e+JAyHiAwWvO5Xz1TubHUDP4i4nWUR4h5/appM0=";
+  };
+
+  patches = [
+    ./fix-pkgconfig-path.patch
+    ./fix-pri-path.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    doxygen
+    qttools
+    wrapQtAppsHook
+  ];
+
+  propagatedBuildInputs = [
+    dtkgui
+    qtdeclarative
+    qtquickcontrols2
+    qtgraphicaleffects
+  ];
+
+  cmakeFlags = [
+    "-DDTK_VERSION=${version}"
+    "-DBUILD_DOCS=ON"
+    "-DBUILD_EXAMPLES=ON"
+    "-DMKSPECS_INSTALL_DIR=${placeholder "dev"}/mkspecs/modules"
+    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
+    "-DQML_INSTALL_DIR=${placeholder "out"}/${qtbase.qtQmlPrefix}"
+  ];
+
+  preConfigure = ''
+    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
+    # A workaround is to set QT_PLUGIN_PATH explicitly
+    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
+    export QML2_IMPORT_PATH=${qtdeclarative.bin}/${qtbase.qtQmlPrefix}
+  '';
+
+  outputs = [ "out" "dev" "doc" ];
+
+  meta = with lib; {
+    description = "A widget development toolkit based on QtQuick/QtQml";
+    homepage = "https://github.com/linuxdeepin/dtkdeclarative";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.deepin.members;
+  };
+}
diff --git a/pkgs/development/libraries/dtkdeclarative/fix-pkgconfig-path.patch b/pkgs/development/libraries/dtkdeclarative/fix-pkgconfig-path.patch
new file mode 100644
index 000000000000..e15ee2f7a0b8
--- /dev/null
+++ b/pkgs/development/libraries/dtkdeclarative/fix-pkgconfig-path.patch
@@ -0,0 +1,14 @@
+diff --git a/misc/dtkdeclarative.pc.in b/misc/dtkdeclarative.pc.in
+index dc3827f..fd0949e 100644
+--- a/misc/dtkdeclarative.pc.in
++++ b/misc/dtkdeclarative.pc.in
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@LIB_INSTALL_DIR@
+-includedir=${prefix}/@INCLUDE_INSTALL_DIR@
++libdir=@LIB_INSTALL_DIR@
++includedir=@INCLUDE_INSTALL_DIR@
+ 
+ Name: DtkDeclarative
+ Description: Deepin Tool Kit DtkDeclarative header files
diff --git a/pkgs/development/libraries/dtkdeclarative/fix-pri-path.patch b/pkgs/development/libraries/dtkdeclarative/fix-pri-path.patch
new file mode 100644
index 000000000000..e622809c3936
--- /dev/null
+++ b/pkgs/development/libraries/dtkdeclarative/fix-pri-path.patch
@@ -0,0 +1,15 @@
+diff --git a/misc/qt_lib_dtkdeclarative.pri.in b/misc/qt_lib_dtkdeclarative.pri.in
+index 8797802..44e32a3 100644
+--- a/misc/qt_lib_dtkdeclarative.pri.in
++++ b/misc/qt_lib_dtkdeclarative.pri.in
+@@ -4,8 +4,8 @@ QT.dtkdeclarative.MINOR_VERSION = @PROJECT_VERSION_MINOR@
+ QT.dtkdeclarative.PATCH_VERSION = @PROJECT_VERSION_PATCH@
+ QT.dtkdeclarative.name = dtkdeclarative
+ QT.dtkdeclarative.module = dtk@DTK_VERSION_MAJOR@declarative
+-QT.dtkdeclarative.libs = @CMAKE_INSTALL_PREFIX@/@LIB_INSTALL_DIR@
+-QT.dtkdeclarative.includes = @CMAKE_INSTALL_PREFIX@/@INCLUDE_INSTALL_DIR@
++QT.dtkdeclarative.libs = @LIB_INSTALL_DIR@
++QT.dtkdeclarative.includes = @INCLUDE_INSTALL_DIR@
+ QT.dtkdeclarative.frameworks =
+ QT.dtkdeclarative.depends = core dbus xml gui dtkcore dtkgui quick quick_private
+ QT.dtkdeclarative.module_config = v2 ltcg
diff --git a/pkgs/development/libraries/dtkgui/default.nix b/pkgs/development/libraries/dtkgui/default.nix
new file mode 100644
index 000000000000..9066a3298574
--- /dev/null
+++ b/pkgs/development/libraries/dtkgui/default.nix
@@ -0,0 +1,74 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, cmake
+, qttools
+, doxygen
+, wrapQtAppsHook
+, qtbase
+, dtkcore
+, qtimageformats
+, lxqt
+, librsvg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dtkgui";
+  version = "5.6.22";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    hash = "sha256-h3DFG6FaJXP9o9u8R31MtX3Z1+P3DrNDT8Xbd8tlI4Y=";
+  };
+
+  patches = [
+    ./fix-pkgconfig-path.patch
+    ./fix-pri-path.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qttools
+    doxygen
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+    lxqt.libqtxdg
+    librsvg
+  ];
+
+  propagatedBuildInputs = [
+    dtkcore
+    qtimageformats
+  ];
+
+  cmakeFlags = [
+    "-DDTK_VERSION=${version}"
+    "-DBUILD_DOCS=ON"
+    "-DMKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs/modules"
+    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
+    "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
+  ];
+
+  preConfigure = ''
+    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
+    # A workaround is to set QT_PLUGIN_PATH explicitly
+    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
+  '';
+
+  outputs = [ "out" "dev" "doc" ];
+
+  meta = with lib; {
+    description = "Deepin Toolkit, gui module for DDE look and feel";
+    homepage = "https://github.com/linuxdeepin/dtkgui";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.deepin.members;
+  };
+}
diff --git a/pkgs/development/libraries/dtkgui/fix-pkgconfig-path.patch b/pkgs/development/libraries/dtkgui/fix-pkgconfig-path.patch
new file mode 100644
index 000000000000..1485baccc204
--- /dev/null
+++ b/pkgs/development/libraries/dtkgui/fix-pkgconfig-path.patch
@@ -0,0 +1,16 @@
+diff --git a/misc/dtkgui.pc.in b/misc/dtkgui.pc.in
+index 89fdbbf..ad817c4 100644
+--- a/misc/dtkgui.pc.in
++++ b/misc/dtkgui.pc.in
+@@ -1,8 +1,8 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@LIBRARY_INSTALL_DIR@
+-includedir=${prefix}/@INCLUDE_INSTALL_DIR@
+-tooldir=${prefix}/@PACKAGE_TOOL_INSTALL_DIR@
++libdir=@LIBRARY_INSTALL_DIR@
++includedir=@INCLUDE_INSTALL_DIR@
++tooldir=@PACKAGE_TOOL_INSTALL_DIR@
+ 
+ Name: dtk@DTK_VERSION_MAJOR@gui
+ Description: Deepin Tool Kit dtkgui header files
diff --git a/pkgs/development/libraries/dtkgui/fix-pri-path.patch b/pkgs/development/libraries/dtkgui/fix-pri-path.patch
new file mode 100644
index 000000000000..b746d34b1c79
--- /dev/null
+++ b/pkgs/development/libraries/dtkgui/fix-pri-path.patch
@@ -0,0 +1,17 @@
+diff --git a/misc/qt_lib_dtkgui.pri.in b/misc/qt_lib_dtkgui.pri.in
+index 28308ee..9fb25e6 100644
+--- a/misc/qt_lib_dtkgui.pri.in
++++ b/misc/qt_lib_dtkgui.pri.in
+@@ -4,9 +4,9 @@ QT.dtkgui.MINOR_VERSION = @PROJECT_VERSION_MINOR@
+ QT.dtkgui.PATCH_VERSION = @PROJECT_VERSION_PATCH@
+ QT.dtkgui.name = dtkgui
+ QT.dtkgui.module = dtk@DTK_VERSION_MAJOR@gui
+-QT.dtkgui.tools = @CMAKE_INSTALL_PREFIX@/@TOOL_INSTALL_DIR@
+-QT.dtkgui.libs = @CMAKE_INSTALL_PREFIX@/@LIBRARY_INSTALL_DIR@
+-QT.dtkgui.includes = @CMAKE_INSTALL_PREFIX@/@INCLUDE_INSTALL_DIR@
++QT.dtkgui.tools = @TOOL_INSTALL_DIR@
++QT.dtkgui.libs = @LIBRARY_INSTALL_DIR@
++QT.dtkgui.includes = @INCLUDE_INSTALL_DIR@
+ QT.dtkgui.frameworks =
+ QT.dtkgui.depends = core gui dtkcore gui_private dbus network
+ QT.dtkgui.module_config = v2 internal_module ltcg
diff --git a/pkgs/development/libraries/dtkwidget/default.nix b/pkgs/development/libraries/dtkwidget/default.nix
new file mode 100644
index 000000000000..59c1ae7be856
--- /dev/null
+++ b/pkgs/development/libraries/dtkwidget/default.nix
@@ -0,0 +1,87 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, pkg-config
+, qttools
+, doxygen
+, wrapQtAppsHook
+, dtkgui
+, qtbase
+, qtmultimedia
+, qtsvg
+, qtx11extras
+, cups
+, gsettings-qt
+, libstartup_notification
+, xorg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dtkwidget";
+  version = "5.6.22";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = pname;
+    rev = version;
+    hash = "sha256-szy1gPm+PsiUXGvo5QuXKYMVPCcaqVX47iu48WXOjWU=";
+  };
+
+  patches = [
+    ./fix-pkgconfig-path.patch
+    ./fix-pri-path.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace src/widgets/dapplication.cpp \
+      --replace "auto dataDirs = DStandardPaths::standardLocations(QStandardPaths::GenericDataLocation);" \
+                "auto dataDirs = DStandardPaths::standardLocations(QStandardPaths::GenericDataLocation) << \"$out/share\";"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    qttools
+    doxygen
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qtbase
+    qtmultimedia
+    qtsvg
+    qtx11extras
+    cups
+    gsettings-qt
+    libstartup_notification
+    xorg.libXdmcp
+  ];
+
+  propagatedBuildInputs = [ dtkgui ];
+
+  cmakeFlags = [
+    "-DDTK_VERSION=${version}"
+    "-DBUILD_DOCS=ON"
+    "-DMKSPECS_INSTALL_DIR=${placeholder "dev"}/mkspecs/modules"
+    "-DQCH_INSTALL_DESTINATION=${placeholder "doc"}/${qtbase.qtDocPrefix}"
+    "-DCMAKE_INSTALL_LIBEXECDIR=${placeholder "dev"}/libexec"
+  ];
+
+  preConfigure = ''
+    # qt.qpa.plugin: Could not find the Qt platform plugin "minimal"
+    # A workaround is to set QT_PLUGIN_PATH explicitly
+    export QT_PLUGIN_PATH=${qtbase.bin}/${qtbase.qtPluginPrefix}
+  '';
+
+  outputs = [ "out" "dev" "doc" ];
+
+  meta = with lib; {
+    description = "Deepin graphical user interface library";
+    homepage = "https://github.com/linuxdeepin/dtkwidget";
+    license = licenses.lgpl3Plus;
+    platforms = platforms.linux;
+    maintainers = teams.deepin.members;
+  };
+}
diff --git a/pkgs/development/libraries/dtkwidget/fix-pkgconfig-path.patch b/pkgs/development/libraries/dtkwidget/fix-pkgconfig-path.patch
new file mode 100644
index 000000000000..df4452259580
--- /dev/null
+++ b/pkgs/development/libraries/dtkwidget/fix-pkgconfig-path.patch
@@ -0,0 +1,14 @@
+diff --git a/misc/DtkWidget.pc.in b/misc/DtkWidget.pc.in
+index 3c610669..b6ed04ca 100644
+--- a/misc/DtkWidget.pc.in
++++ b/misc/DtkWidget.pc.in
+@@ -1,7 +1,7 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${prefix}/@LIBRARY_INSTALL_DIR@
+-includedir=${prefix}/@INCLUDE_INSTALL_DIR@
++libdir=@LIBRARY_INSTALL_DIR@
++includedir=@INCLUDE_INSTALL_DIR@
+ 
+ Name: dtk@DTK_VERSION_MAJOR@widget
+ Description: Deepin Tool Kit dtkwidget header files
diff --git a/pkgs/development/libraries/dtkwidget/fix-pri-path.patch b/pkgs/development/libraries/dtkwidget/fix-pri-path.patch
new file mode 100644
index 000000000000..cf2faac94855
--- /dev/null
+++ b/pkgs/development/libraries/dtkwidget/fix-pri-path.patch
@@ -0,0 +1,17 @@
+diff --git a/misc/qt_lib_DtkWidget.pri.in b/misc/qt_lib_DtkWidget.pri.in
+index 623878d3..561f5186 100644
+--- a/misc/qt_lib_DtkWidget.pri.in
++++ b/misc/qt_lib_DtkWidget.pri.in
+@@ -4,9 +4,9 @@ QT.dtkwidget.MINOR_VERSION = @PROJECT_VERSION_MINOR@
+ QT.dtkwidget.PATCH_VERSION = @PROJECT_VERSION_PATCH@
+ QT.dtkwidget.name = dtkwidget
+ QT.dtkwidget.module = dtk@DTK_VERSION_MAJOR@widget
+-QT.dtkwidget.tools = @CMAKE_INSTALL_PREFIX@/@TOOL_INSTALL_DIR@
+-QT.dtkwidget.libs = @CMAKE_INSTALL_PREFIX@/@LIBRARY_INSTALL_DIR@
+-QT.dtkwidget.includes = @CMAKE_INSTALL_PREFIX@/@INCLUDE_INSTALL_DIR@
++QT.dtkwidget.tools = @TOOL_INSTALL_DIR@
++QT.dtkwidget.libs = @LIBRARY_INSTALL_DIR@
++QT.dtkwidget.includes = @INCLUDE_INSTALL_DIR@
+ QT.dtkwidget.frameworks =
+ QT.dtkwidget.depends = core gui dtkcore network concurrent dtkgui printsupport printsupport_private widgets widgets_private gui_private x11extras dbus
+ QT.dtkwidget.module_config = v2 internal_module ltcg
diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 0cf6ab88c323..bf54b1defce7 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -94,6 +94,16 @@ in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdP
 
   appstream-qt = callPackage ../development/libraries/appstream/qt.nix { };
 
+  dtkcommon = callPackage ../development/libraries/dtkcommon { };
+
+  dtkcore = callPackage ../development/libraries/dtkcore { };
+
+  dtkgui = callPackage ../development/libraries/dtkgui { };
+
+  dtkwidget = callPackage ../development/libraries/dtkwidget { };
+
+  dtkdeclarative = callPackage ../development/libraries/dtkdeclarative { };
+
   dxflib = callPackage ../development/libraries/dxflib {};
 
   drumstick = callPackage ../development/libraries/drumstick { };
