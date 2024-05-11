From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/49] deepin.dde-shell: init at 0.0.17
Date: Sat, 11 May 2024 08:30:02 +0000
Message-ID: <310778.patch.4438aef1a239@nixpkgs.nixlore.dev>
In-Reply-To: <310778@nixpkgs.nixlore.dev>
References: <310778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310778/commits/4438aef1a23958faacf1a75afbf84e57e98f11c7
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/core/dde-shell/default.nix         | 65 +++++++++++++++++++
 .../dde-shell/disable-plugins-use-qt5.diff    | 18 +++++
 .../core/dde-shell/fix-path-for-nixos.diff    | 17 +++++
 .../fix-translations-cant-install.diff        | 24 +++++++
 pkgs/desktops/deepin/default.nix              |  1 +
 5 files changed, 125 insertions(+)
 create mode 100644 pkgs/desktops/deepin/core/dde-shell/default.nix
 create mode 100644 pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff
 create mode 100644 pkgs/desktops/deepin/core/dde-shell/fix-path-for-nixos.diff
 create mode 100644 pkgs/desktops/deepin/core/dde-shell/fix-translations-cant-install.diff

diff --git a/pkgs/desktops/deepin/core/dde-shell/default.nix b/pkgs/desktops/deepin/core/dde-shell/default.nix
new file mode 100644
index 000000000000..c6bb4337ea98
--- /dev/null
+++ b/pkgs/desktops/deepin/core/dde-shell/default.nix
@@ -0,0 +1,65 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, extra-cmake-modules
+, pkg-config
+, wrapQtAppsHook
+, wayland-scanner
+, dtk6declarative
+, dtk6widget
+, qt6Packages
+, libsForQt5
+, wayland
+, wayland-protocols
+, yaml-cpp
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dde-shell";
+  version = "0.0.17";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = "dde-shell";
+    rev = "e666b487d978d34c8f7f7488d42482397755615c";
+    hash = "sha256-DvcxCLKTddUtPELMN7oBcQPSbHoNWEmXYLeCo3O8rOg=";
+  };
+
+  patches = [
+    ./disable-plugins-use-qt5.diff
+    ./fix-translations-cant-install.diff
+    ./fix-path-for-nixos.diff
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+    qt6Packages.qttools
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    qt6Packages.qtbase
+    qt6Packages.qtwayland
+    dtk6declarative
+    dtk6widget
+    wayland
+    wayland-protocols
+    yaml-cpp
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "SYSTEMD_USER_UNIT_DIR" "${placeholder "out"}/lib/systemd/user")
+  ];
+
+  meta = {
+    description = "A plugin system that integrates plugins developed on DDE";
+    homepage = "https://github.com/linuxdeepin/dde-shell";
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ rewine ];
+  };
+})
diff --git a/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff b/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff
new file mode 100644
index 000000000000..0625bcf2dbce
--- /dev/null
+++ b/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff
@@ -0,0 +1,18 @@
+diff --git a/panels/dock/CMakeLists.txt b/panels/dock/CMakeLists.txt
+index 1a20179..83c5ff2 100644
+--- a/panels/dock/CMakeLists.txt
++++ b/panels/dock/CMakeLists.txt
+@@ -85,11 +85,11 @@ add_subdirectory(searchitem)
+ add_subdirectory(launcherItem)
+ add_subdirectory(showdesktop)
+ add_subdirectory(taskmanager)
+-add_subdirectory(tray)
++#add_subdirectory(tray)
+ add_subdirectory(multitaskview)
+ 
+ # dock plugin load program
+-add_subdirectory(dockplugin)
++#add_subdirectory(dockplugin)
+ 
+ # dock qml element(include Dock.xx defines and DockCompositor)
+ file(
diff --git a/pkgs/desktops/deepin/core/dde-shell/fix-path-for-nixos.diff b/pkgs/desktops/deepin/core/dde-shell/fix-path-for-nixos.diff
new file mode 100644
index 000000000000..cc334a3220a4
--- /dev/null
+++ b/pkgs/desktops/deepin/core/dde-shell/fix-path-for-nixos.diff
@@ -0,0 +1,17 @@
+diff --git a/misc/DDEShellConfig.cmake.in b/misc/DDEShellConfig.cmake.in
+index e28cc2f..3875769 100644
+--- a/misc/DDEShellConfig.cmake.in
++++ b/misc/DDEShellConfig.cmake.in
+@@ -5,9 +5,9 @@ find_dependency(Dtk@DTK_VERSION_MAJOR@Gui)
+ find_package(Qt@QT_VERSION_MAJOR@ COMPONENTS Qml Quick REQUIRED)
+ 
+ include(${CMAKE_CURRENT_LIST_DIR}/DDEShellTargets.cmake)
+-set(DDE_SHELL_PACKAGE_INSTALL_DIR @CMAKE_INSTALL_PREFIX@/@DDE_SHELL_PACKAGE_INSTALL_DIR@)
+-set(DDE_SHELL_PLUGIN_INSTALL_DIR @CMAKE_INSTALL_PREFIX@/@DDE_SHELL_PLUGIN_INSTALL_DIR@)
+-set(DDE_SHELL_TRANSLATION_INSTALL_DIR @CMAKE_INSTALL_PREFIX@/@DDE_SHELL_TRANSLATION_INSTALL_DIR@)
++set(DDE_SHELL_PACKAGE_INSTALL_DIR ${CMAKE_INSTALL_DATADIR}/dde-shell)
++set(DDE_SHELL_PLUGIN_INSTALL_DIR ${CMAKE_INSTALL_LIBDIR}/dde-shell)
++set(DDE_SHELL_TRANSLATION_INSTALL_DIR ${CMAKE_INSTALL_DATADIR}/dde-shell)
+ check_required_components(Dtk@DTK_VERSION_MAJOR@Core)
+ 
+ include("${CMAKE_CURRENT_LIST_DIR}/DDEShellPackageMacros.cmake")
diff --git a/pkgs/desktops/deepin/core/dde-shell/fix-translations-cant-install.diff b/pkgs/desktops/deepin/core/dde-shell/fix-translations-cant-install.diff
new file mode 100644
index 000000000000..691f2d21ff9a
--- /dev/null
+++ b/pkgs/desktops/deepin/core/dde-shell/fix-translations-cant-install.diff
@@ -0,0 +1,24 @@
+diff --git a/cmake/DDEShellPackageMacros.cmake b/cmake/DDEShellPackageMacros.cmake
+index c9fa45a..b9d9d2c 100644
+--- a/cmake/DDEShellPackageMacros.cmake
++++ b/cmake/DDEShellPackageMacros.cmake
+@@ -73,9 +73,9 @@ function(ds_handle_package_translation)
+     )
+ 
+     set(package_dirs ${PROJECT_BINARY_DIR}/packages/${_config_PACKAGE}/)
+-    set_source_files_properties(${TRANSLATION_FILES}
+-        PROPERTIES OUTPUT_LOCATION "${package_dirs}/translations"
+-    )
++    #set_source_files_properties(${TRANSLATION_FILES}
++    #    PROPERTIES OUTPUT_LOCATION "${package_dirs}/translations"
++    #)
+ 
+     add_custom_target(${_config_PACKAGE}_translation ALL
+         SOURCES ${TRANSLATION_FILES}
+@@ -89,4 +89,4 @@ function(ds_handle_package_translation)
+ 
+     # /usr/share/dde-shell/org.deepin.xxx/translations/org.deepin.xxx.qm
+     install(FILES ${TRANSLATED_FILES} DESTINATION ${DDE_SHELL_TRANSLATION_INSTALL_DIR}/${_config_PACKAGE}/translations)
+-endfunction()
+\ No newline at end of file
++endfunction()
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 4b2dc27c1100..252e58449b55 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -49,6 +49,7 @@ let
     dpa-ext-gnomekeyring = callPackage ./core/dpa-ext-gnomekeyring { };
     dde-gsettings-schemas = callPackage ./core/dde-gsettings-schemas { };
     dde-widgets = callPackage ./core/dde-widgets { };
+    dde-shell = callPackage ./core/dde-shell { };
 
     #### Dtk Application
     deepin-album = callPackage ./apps/deepin-album { };
