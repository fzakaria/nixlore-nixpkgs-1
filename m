From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/49] deepin.dde-shell: 0.0.17 -> 0.0.23-unstable-2024-06-11
Date: Sat, 11 May 2024 08:30:45 +0000
Message-ID: <310778.patch.d8cb64ad2561@nixpkgs.nixlore.dev>
In-Reply-To: <310778@nixpkgs.nixlore.dev>
References: <310778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310778/commits/d8cb64ad2561302b01194dc6db4eef52820a6eb8
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/core/dde-shell/default.nix         | 45 +++++++++++++++----
 .../dde-shell/disable-plugins-use-qt5.diff    |  2 +-
 .../fix-translations-cant-install.diff        | 24 ----------
 .../deepin/core/dde-shell/only-use-qt6.diff   | 26 +++++++++++
 4 files changed, 64 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/core/dde-shell/fix-translations-cant-install.diff
 create mode 100644 pkgs/desktops/deepin/core/dde-shell/only-use-qt6.diff

diff --git a/pkgs/desktops/deepin/core/dde-shell/default.nix b/pkgs/desktops/deepin/core/dde-shell/default.nix
index c6bb4337ea98..8a66181c2fc9 100644
--- a/pkgs/desktops/deepin/core/dde-shell/default.nix
+++ b/pkgs/desktops/deepin/core/dde-shell/default.nix
@@ -8,30 +8,44 @@
 , wayland-scanner
 , dtk6declarative
 , dtk6widget
+, dde-qt-dbus-factory
 , qt6Packages
-, libsForQt5
+, qt6integration
+, qt6platform-plugins
+, kdePackages
 , wayland
 , wayland-protocols
 , yaml-cpp
+, xorg
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dde-shell";
-  version = "0.0.17";
+  version = "0.0.23-unstable-2024-06-11";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = "dde-shell";
-    rev = "e666b487d978d34c8f7f7488d42482397755615c";
-    hash = "sha256-DvcxCLKTddUtPELMN7oBcQPSbHoNWEmXYLeCo3O8rOg=";
+    rev = "d68cc64ad2cd6978af2f34deb3ef48f991d54fc3";
+    hash = "sha256-hVrdfbtcL3EJitiDghNSuGr5MX/VVT1J3tuY6wjwYcw=";
   };
 
   patches = [
     ./disable-plugins-use-qt5.diff
-    ./fix-translations-cant-install.diff
     ./fix-path-for-nixos.diff
+    ./only-use-qt6.diff # remove in next release
   ];
 
+  postPatch = ''
+    for file in $(grep -rl "/usr/lib/dde-dock/tmp"); do
+      substituteInPlace $file --replace-fail "/usr/lib/dde-dock/tmp" "/run/current-system/sw/lib/dde-dock/tmp"
+    done
+
+    for file in $(grep -rl "/usr/lib/deepin-daemon"); do
+      substituteInPlace $file --replace-fail "/usr/lib/deepin-daemon" "/run/current-system/sw/lib/deepin-daemon"
+    done
+  '';
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
@@ -42,17 +56,32 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    qt6Packages.qtbase
-    qt6Packages.qtwayland
     dtk6declarative
     dtk6widget
+    dde-qt-dbus-factory
+    qt6Packages.qtbase
+    qt6Packages.qtwayland
+    qt6Packages.qtsvg
+    qt6platform-plugins
+    kdePackages.networkmanager-qt
     wayland
     wayland-protocols
     yaml-cpp
+    xorg.libXcursor
+    xorg.libXres
   ];
 
+  env.PKG_CONFIG_SYSTEMD_SYSTEMDUSERUNITDIR = "${placeholder "out"}/lib/systemd/user";
+
   cmakeFlags = [
-    (lib.cmakeFeature "SYSTEMD_USER_UNIT_DIR" "${placeholder "out"}/lib/systemd/user")
+    "-DQML_INSTALL_DIR=${placeholder "out"}/${qt6Packages.qtbase.qtQmlPrefix}"
+  ];
+
+  qtWrapperArgs = [
+     # qt6integration must be placed before qtsvg in QT_PLUGIN_PATH
+     "--prefix QT_PLUGIN_PATH : ${qt6integration}/${qt6Packages.qtbase.qtPluginPrefix}"
+     "--suffix DDE_SHELL_PLUGIN_PATH : /run/current-system/sw/lib/dde-shell"
+     "--suffix DDE_SHELL_PACKAGE_PATH : /run/current-system/sw/share/dde-shell"
   ];
 
   meta = {
diff --git a/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff b/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff
index 0625bcf2dbce..0e1107abc7dc 100644
--- a/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff
+++ b/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff
@@ -7,7 +7,7 @@ index 1a20179..83c5ff2 100644
  add_subdirectory(showdesktop)
  add_subdirectory(taskmanager)
 -add_subdirectory(tray)
-+#add_subdirectory(tray)
++ add_subdirectory(tray)
  add_subdirectory(multitaskview)
  
  # dock plugin load program
diff --git a/pkgs/desktops/deepin/core/dde-shell/fix-translations-cant-install.diff b/pkgs/desktops/deepin/core/dde-shell/fix-translations-cant-install.diff
deleted file mode 100644
index 691f2d21ff9a..000000000000
--- a/pkgs/desktops/deepin/core/dde-shell/fix-translations-cant-install.diff
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/cmake/DDEShellPackageMacros.cmake b/cmake/DDEShellPackageMacros.cmake
-index c9fa45a..b9d9d2c 100644
---- a/cmake/DDEShellPackageMacros.cmake
-+++ b/cmake/DDEShellPackageMacros.cmake
-@@ -73,9 +73,9 @@ function(ds_handle_package_translation)
-     )
- 
-     set(package_dirs ${PROJECT_BINARY_DIR}/packages/${_config_PACKAGE}/)
--    set_source_files_properties(${TRANSLATION_FILES}
--        PROPERTIES OUTPUT_LOCATION "${package_dirs}/translations"
--    )
-+    #set_source_files_properties(${TRANSLATION_FILES}
-+    #    PROPERTIES OUTPUT_LOCATION "${package_dirs}/translations"
-+    #)
- 
-     add_custom_target(${_config_PACKAGE}_translation ALL
-         SOURCES ${TRANSLATION_FILES}
-@@ -89,4 +89,4 @@ function(ds_handle_package_translation)
- 
-     # /usr/share/dde-shell/org.deepin.xxx/translations/org.deepin.xxx.qm
-     install(FILES ${TRANSLATED_FILES} DESTINATION ${DDE_SHELL_TRANSLATION_INSTALL_DIR}/${_config_PACKAGE}/translations)
--endfunction()
-\ No newline at end of file
-+endfunction()
diff --git a/pkgs/desktops/deepin/core/dde-shell/only-use-qt6.diff b/pkgs/desktops/deepin/core/dde-shell/only-use-qt6.diff
new file mode 100644
index 000000000000..cdfad415403e
--- /dev/null
+++ b/pkgs/desktops/deepin/core/dde-shell/only-use-qt6.diff
@@ -0,0 +1,26 @@
+diff --git a/panels/dock/tray/CMakeLists.txt b/panels/dock/tray/CMakeLists.txt
+index ed6da31..1a33d06 100644
+--- a/panels/dock/tray/CMakeLists.txt
++++ b/panels/dock/tray/CMakeLists.txt
+@@ -10,7 +10,7 @@ endif()
+ 
+ # project(dde-dock)
+ 
+-find_package(DtkTools REQUIRED)
++find_package(Dtk6Tools REQUIRED)
+ 
+ set(CMAKE_THREAD_LIBS_INIT "-lpthread")
+ set(CMAKE_HAVE_THREADS_LIBRARY 1)
+diff --git a/panels/dock/tray/frame/CMakeLists.txt b/panels/dock/tray/frame/CMakeLists.txt
+index b55aa48..0a397cb 100644
+--- a/panels/dock/tray/frame/CMakeLists.txt
++++ b/panels/dock/tray/frame/CMakeLists.txt
+@@ -22,7 +22,7 @@ find_package(Qt6WaylandClient REQUIRED)
+ find_package(Dtk6Gui REQUIRED)
+ find_package(Dtk6Core REQUIRED)
+ find_package(Dtk6Widget REQUIRED)
+-find_package(DtkCMake REQUIRED)
++find_package(Dtk6CMake REQUIRED)
+ # find_package(dbusmenu-qt6 REQUIRED)
+ find_package(ECM REQUIRED NO_MODULE)
+ set(CMAKE_MODULE_PATH ${ECM_MODULE_PATH})
