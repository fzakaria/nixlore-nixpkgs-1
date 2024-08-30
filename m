From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] deepin.dde-shell: 0.0.23-unstable-2024-06-11 -> 0.0.43
Date: Fri, 30 Aug 2024 13:13:06 +0000
Message-ID: <338402.patch.bff2d3150f18@nixpkgs.nixlore.dev>
In-Reply-To: <338402@nixpkgs.nixlore.dev>
References: <338402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338402/commits/bff2d3150f18dfff8a675cce8317786e56a0529f
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/core/dde-shell/default.nix         | 26 +++++++++++--------
 .../dde-shell/disable-plugins-use-qt5.diff    | 18 -------------
 .../deepin/core/dde-shell/only-use-qt6.diff   | 26 -------------------
 3 files changed, 15 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff
 delete mode 100644 pkgs/desktops/deepin/core/dde-shell/only-use-qt6.diff

diff --git a/pkgs/desktops/deepin/core/dde-shell/default.nix b/pkgs/desktops/deepin/core/dde-shell/default.nix
index 72696ba35214..4f4a3f0f71e6 100644
--- a/pkgs/desktops/deepin/core/dde-shell/default.nix
+++ b/pkgs/desktops/deepin/core/dde-shell/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   extra-cmake-modules,
   pkg-config,
@@ -13,7 +14,7 @@
   qt6Packages,
   qt6integration,
   qt6platform-plugins,
-  kdePackages,
+  dde-tray-loader,
   wayland,
   wayland-protocols,
   yaml-cpp,
@@ -22,24 +23,27 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dde-shell";
-  version = "0.0.23-unstable-2024-06-11";
+  version = "0.0.43";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = "dde-shell";
-    rev = "d68cc64ad2cd6978af2f34deb3ef48f991d54fc3";
-    hash = "sha256-hVrdfbtcL3EJitiDghNSuGr5MX/VVT1J3tuY6wjwYcw=";
+    rev = finalAttrs.version;
+    hash = "sha256-wSk1gEJbTxKUPZ6DiTeVw2qyX+CwANA37ZP0tXnz0J0=";
   };
 
   patches = [
-    ./disable-plugins-use-qt5.diff
     ./fix-path-for-nixos.diff
-    ./only-use-qt6.diff # remove in next release
+    (fetchpatch {
+      name = "fix-libdock-plugin_so-contains-a-forbidden-reference.diff";
+      url = "https://github.com/linuxdeepin/dde-shell/commit/bf9a0472bc44748a3c389d796d144dad6b13617b.patch";
+      hash = "sha256-cP5zMsfPyi4FIR1OIbVSnn+Z+KqRuIK7a214VjVb/7w=";
+    })
   ];
 
   postPatch = ''
-    for file in $(grep -rl "/usr/lib/dde-dock/tmp"); do
-      substituteInPlace $file --replace-fail "/usr/lib/dde-dock/tmp" "/run/current-system/sw/lib/dde-dock/tmp"
+    for file in $(grep -rl "/usr/lib/dde-dock"); do
+      substituteInPlace $file --replace-fail "/usr/lib/dde-dock" "/run/current-system/sw/lib/dde-dock"
     done
 
     for file in $(grep -rl "/usr/lib/deepin-daemon"); do
@@ -57,6 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    dde-tray-loader
     dtk6declarative
     dtk6widget
     dde-qt-dbus-factory
@@ -64,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6Packages.qtwayland
     qt6Packages.qtsvg
     qt6platform-plugins
-    kdePackages.networkmanager-qt
+    qt6integration
     wayland
     wayland-protocols
     yaml-cpp
@@ -77,8 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [ "-DQML_INSTALL_DIR=${placeholder "out"}/${qt6Packages.qtbase.qtQmlPrefix}" ];
 
   qtWrapperArgs = [
-    # qt6integration must be placed before qtsvg in QT_PLUGIN_PATH
-    "--prefix QT_PLUGIN_PATH : ${qt6integration}/${qt6Packages.qtbase.qtPluginPrefix}"
+    "--prefix TRAY_LOADER_EXECUTE_PATH : ${dde-tray-loader}/libexec/trayplugin-loader"
     "--suffix DDE_SHELL_PLUGIN_PATH : /run/current-system/sw/lib/dde-shell"
     "--suffix DDE_SHELL_PACKAGE_PATH : /run/current-system/sw/share/dde-shell"
   ];
diff --git a/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff b/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff
deleted file mode 100644
index 0e1107abc7dc..000000000000
--- a/pkgs/desktops/deepin/core/dde-shell/disable-plugins-use-qt5.diff
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/panels/dock/CMakeLists.txt b/panels/dock/CMakeLists.txt
-index 1a20179..83c5ff2 100644
---- a/panels/dock/CMakeLists.txt
-+++ b/panels/dock/CMakeLists.txt
-@@ -85,11 +85,11 @@ add_subdirectory(searchitem)
- add_subdirectory(launcherItem)
- add_subdirectory(showdesktop)
- add_subdirectory(taskmanager)
--add_subdirectory(tray)
-+ add_subdirectory(tray)
- add_subdirectory(multitaskview)
- 
- # dock plugin load program
--add_subdirectory(dockplugin)
-+#add_subdirectory(dockplugin)
- 
- # dock qml element(include Dock.xx defines and DockCompositor)
- file(
diff --git a/pkgs/desktops/deepin/core/dde-shell/only-use-qt6.diff b/pkgs/desktops/deepin/core/dde-shell/only-use-qt6.diff
deleted file mode 100644
index cdfad415403e..000000000000
--- a/pkgs/desktops/deepin/core/dde-shell/only-use-qt6.diff
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/panels/dock/tray/CMakeLists.txt b/panels/dock/tray/CMakeLists.txt
-index ed6da31..1a33d06 100644
---- a/panels/dock/tray/CMakeLists.txt
-+++ b/panels/dock/tray/CMakeLists.txt
-@@ -10,7 +10,7 @@ endif()
- 
- # project(dde-dock)
- 
--find_package(DtkTools REQUIRED)
-+find_package(Dtk6Tools REQUIRED)
- 
- set(CMAKE_THREAD_LIBS_INIT "-lpthread")
- set(CMAKE_HAVE_THREADS_LIBRARY 1)
-diff --git a/panels/dock/tray/frame/CMakeLists.txt b/panels/dock/tray/frame/CMakeLists.txt
-index b55aa48..0a397cb 100644
---- a/panels/dock/tray/frame/CMakeLists.txt
-+++ b/panels/dock/tray/frame/CMakeLists.txt
-@@ -22,7 +22,7 @@ find_package(Qt6WaylandClient REQUIRED)
- find_package(Dtk6Gui REQUIRED)
- find_package(Dtk6Core REQUIRED)
- find_package(Dtk6Widget REQUIRED)
--find_package(DtkCMake REQUIRED)
-+find_package(Dtk6CMake REQUIRED)
- # find_package(dbusmenu-qt6 REQUIRED)
- find_package(ECM REQUIRED NO_MODULE)
- set(CMAKE_MODULE_PATH ${ECM_MODULE_PATH})
