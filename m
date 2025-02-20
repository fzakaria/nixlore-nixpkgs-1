From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lomiri.lomiri-indicator-transfer-unwrapped: init at 1.2.0
Date: Thu, 20 Feb 2025 22:36:27 +0000
Message-ID: <383771.patch.7d0adece01e0@nixpkgs.nixlore.dev>
In-Reply-To: <383771@nixpkgs.nixlore.dev>
References: <383771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383771/commits/7d0adece01e0727b3cd38b10815e227389fcff33
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |   1 +
 ...1-Handle-plugin-location-via-wrapper.patch | 169 ++++++++++++++++++
 .../lomiri-indicator-transfer/default.nix     | 124 +++++++++++++
 3 files changed, 294 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-indicator-transfer/2001-Handle-plugin-location-via-wrapper.patch
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-indicator-transfer/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index d5bb64b2893b..f5cb3ae36019 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -64,6 +64,7 @@ let
       lomiri-download-manager = callPackage ./services/lomiri-download-manager { };
       lomiri-history-service = callPackage ./services/lomiri-history-service { };
       lomiri-indicator-network = callPackage ./services/lomiri-indicator-network { };
+      lomiri-indicator-transfer-unwrapped = callPackage ./services/lomiri-indicator-transfer { };
       lomiri-polkit-agent = callPackage ./services/lomiri-polkit-agent { };
       lomiri-telephony-service = callPackage ./services/lomiri-telephony-service { };
       lomiri-thumbnailer = callPackage ./services/lomiri-thumbnailer { };
diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/2001-Handle-plugin-location-via-wrapper.patch b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/2001-Handle-plugin-location-via-wrapper.patch
new file mode 100644
index 000000000000..85a6ba40a094
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/2001-Handle-plugin-location-via-wrapper.patch
@@ -0,0 +1,169 @@
+From c9ba906c9878f3b8c8c876438d82ec5d4c90af4c Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Thu, 20 Feb 2025 20:07:18 +0100
+Subject: [PATCH] Handle plugin location via wrapper
+
+---
+ CMakeLists.txt                            | 11 +++++++++--
+ data/CMakeLists.txt                       |  2 --
+ data/lomiri-indicator-transfer.desktop.in |  2 +-
+ data/lomiri-indicator-transfer.pc.in      |  3 ++-
+ data/lomiri-indicator-transfer.service.in |  2 +-
+ src/CMakeLists.txt                        |  8 +++++---
+ src/dm-plugin/CMakeLists.txt              |  2 +-
+ src/main.cpp                              | 14 +++++++++++++-
+ 8 files changed, 32 insertions(+), 12 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b4397bc..dc59965 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -21,8 +21,15 @@ if (EXISTS "/etc/debian_version") # Workaround for libexecdir on debian
+   set (CMAKE_INSTALL_LIBEXECDIR "${CMAKE_INSTALL_LIBDIR}")
+   set (CMAKE_INSTALL_FULL_LIBEXECDIR "${CMAKE_INSTALL_FULL_LIBDIR}")
+ endif ()
+-set (CMAKE_INSTALL_PKGLIBEXECDIR "${CMAKE_INSTALL_LIBEXECDIR}/${CMAKE_PROJECT_NAME}")
+-set (CMAKE_INSTALL_FULL_PKGLIBEXECDIR "${CMAKE_INSTALL_FULL_LIBEXECDIR}/${CMAKE_PROJECT_NAME}")
++
++set (PLUGINDIR "${CMAKE_INSTALL_LIBEXECDIR}/${CMAKE_PROJECT_NAME}")
++set (PLUGINDIR_SUFFIX "${PLUGINDIR}")
++
++if (CMAKE_VERSION VERSION_LESS "3.20")
++    file (RELATIVE_PATH PLUGINDIR_SUFFIX "${CMAKE_INSTALL_PREFIX}" "${PLUGINDIR}")
++else()
++    cmake_path (RELATIVE_PATH PLUGINDIR_SUFFIX BASE_DIRECTORY "${CMAKE_INSTALL_PREFIX}")
++endif()
+ 
+ ##
+ ## Version
+diff --git a/data/CMakeLists.txt b/data/CMakeLists.txt
+index e5e5b85..b356d40 100644
+--- a/data/CMakeLists.txt
++++ b/data/CMakeLists.txt
+@@ -11,7 +11,6 @@ set (SYSTEMD_USER_FILE "${CMAKE_CURRENT_BINARY_DIR}/${SYSTEMD_USER_NAME}")
+ set (SYSTEMD_USER_FILE_IN "${CMAKE_CURRENT_SOURCE_DIR}/${SYSTEMD_USER_NAME}.in")
+ 
+ # build it
+-set (pkglibexecdir "${CMAKE_INSTALL_FULL_PKGLIBEXECDIR}")
+ configure_file ("${SYSTEMD_USER_FILE_IN}" "${SYSTEMD_USER_FILE}")
+ 
+ # install it
+@@ -31,7 +30,6 @@ set (XDG_AUTOSTART_FILE "${CMAKE_CURRENT_BINARY_DIR}/${XDG_AUTOSTART_NAME}")
+ set (XDG_AUTOSTART_FILE_IN "${CMAKE_CURRENT_SOURCE_DIR}/${XDG_AUTOSTART_NAME}.in")
+ 
+ # build it
+-set (pkglibexecdir "${CMAKE_INSTALL_FULL_PKGLIBEXECDIR}")
+ configure_file ("${XDG_AUTOSTART_FILE_IN}" "${XDG_AUTOSTART_FILE}")
+ 
+ # install it
+diff --git a/data/lomiri-indicator-transfer.desktop.in b/data/lomiri-indicator-transfer.desktop.in
+index 384c088..08c0847 100644
+--- a/data/lomiri-indicator-transfer.desktop.in
++++ b/data/lomiri-indicator-transfer.desktop.in
+@@ -1,7 +1,7 @@
+ [Desktop Entry]
+ Type=Application
+ Name=Lomiri Indicator Transfer
+-Exec=@pkglibexecdir@/lomiri-indicator-transfer-service
++Exec=@PLUGINDIR@/lomiri-indicator-transfer-service
+ OnlyShowIn=Unity;GNOME;
+ NoDisplay=true
+ StartupNotify=false
+diff --git a/data/lomiri-indicator-transfer.pc.in b/data/lomiri-indicator-transfer.pc.in
+index 5ed09c0..c7d1eff 100644
+--- a/data/lomiri-indicator-transfer.pc.in
++++ b/data/lomiri-indicator-transfer.pc.in
+@@ -1,6 +1,7 @@
++prefix=@CMAKE_INSTALL_PREFIX@
+ libdir=@CMAKE_INSTALL_FULL_LIBDIR@
+ includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@/@CMAKE_PROJECT_NAME@
+-plugindir=@CMAKE_INSTALL_FULL_PKGLIBEXECDIR@
++plugindir=${prefix}/@PLUGINDIR_SUFFIX@
+ 
+ Name: @CMAKE_PROJECT_NAME@
+ Description: Developer files for @CMAKE_PROJECT_NAME@
+diff --git a/data/lomiri-indicator-transfer.service.in b/data/lomiri-indicator-transfer.service.in
+index 8ebc933..86386d0 100644
+--- a/data/lomiri-indicator-transfer.service.in
++++ b/data/lomiri-indicator-transfer.service.in
+@@ -4,7 +4,7 @@ PartOf=graphical-session.target
+ PartOf=lomiri-indicators.target
+ 
+ [Service]
+-ExecStart=@pkglibexecdir@/lomiri-indicator-transfer-service
++ExecStart=@PLUGINDIR@/lomiri-indicator-transfer-service
+ Restart=on-failure
+ 
+ [Install]
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index d42b087..f668b8b 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -33,13 +33,15 @@ link_directories (${SERVICE_DEPS_LIBRARY_DIRS})
+ set (SERVICE_EXEC_HANDWRITTEN_SOURCES main.cpp)
+ add_executable (${SERVICE_EXEC} ${SERVICE_EXEC_HANDWRITTEN_SOURCES})
+ target_link_libraries (${SERVICE_EXEC} ${SERVICE_LIB} ${SERVICE_DEPS_LIBRARIES} ${GCOV_LIBS})
+-install (TARGETS ${SERVICE_EXEC} RUNTIME DESTINATION ${CMAKE_INSTALL_FULL_PKGLIBEXECDIR})
++install (TARGETS ${SERVICE_EXEC} RUNTIME DESTINATION ${PLUGINDIR})
+ 
+ # add warnings/coverage info on handwritten files
+ # but not the generated ones...
+ set_property (SOURCE ${SERVICE_LIB_HANDWRITTEN_SOURCES} ${SERVICE_EXEC_HANDWRITTEN_SOURCES}
+-              APPEND_STRING PROPERTY COMPILE_FLAGS " -std=c++11 -fPIC -g ${CXX_WARNING_ARGS} ${GCOV_FLAGS}")
++              APPEND_STRING PROPERTY COMPILE_FLAGS " -fPIC -g ${CXX_WARNING_ARGS} ${GCOV_FLAGS}")
+ 
+-set_property (SOURCE main.cpp APPEND PROPERTY COMPILE_DEFINITIONS PLUGINDIR="${CMAKE_INSTALL_FULL_PKGLIBEXECDIR}")
++set_property (SOURCE main.cpp APPEND PROPERTY COMPILE_DEFINITIONS
++              PLUGINDIR_FALLBACK="${CMAKE_INSTALL_PREFIX}"
++              PLUGINDIR_SUFFIX="${PLUGINDIR_SUFFIX}")
+ 
+ add_subdirectory (dm-plugin)
+diff --git a/src/dm-plugin/CMakeLists.txt b/src/dm-plugin/CMakeLists.txt
+index ee6505b..ab59ccd 100644
+--- a/src/dm-plugin/CMakeLists.txt
++++ b/src/dm-plugin/CMakeLists.txt
+@@ -15,7 +15,7 @@ target_link_libraries (${DM_LIB}
+     ${SERVICE_DEPS_LIBRARIES}
+     ${GCOV_LIBS})
+ 
+-install(TARGETS ${DM_LIB} LIBRARY DESTINATION ${CMAKE_INSTALL_FULL_PKGLIBEXECDIR})
++install(TARGETS ${DM_LIB} LIBRARY DESTINATION ${PLUGINDIR})
+ 
+ set_property (SOURCE ${DM_SOURCES}
+               APPEND_STRING PROPERTY COMPILE_FLAGS " -fPIC -g ${CXX_WARNING_ARGS} ${GCOV_FLAGS}")
+diff --git a/src/main.cpp b/src/main.cpp
+index 385add9..095c336 100644
+--- a/src/main.cpp
++++ b/src/main.cpp
+@@ -25,6 +25,9 @@
+ #include <glib/gi18n.h> // bindtextdomain()
+ #include <gio/gio.h>
+ 
++#include <cstdlib>
++#include <cstring>
++#include <filesystem>
+ #include <locale.h>
+ 
+ using namespace lomiri::indicator::transfer;
+@@ -43,8 +46,17 @@ main(int /*argc*/, char** /*argv*/)
+ 
+     auto loop = g_main_loop_new(nullptr, false);
+ 
++    // Find out where we should look for plugins
++		std::filesystem::path pluginDir(PLUGINDIR_FALLBACK);
++
++    const char* pluginDirEnv = std::getenv("LOMIRI_INDICATOR_TRANSFER_PLUGINDIR");
++    if(std::strlen(pluginDirEnv) > 0)
++        pluginDir = pluginDirEnv;
++
++    pluginDir /= PLUGINDIR_SUFFIX;
++
+     // run until we lose the busname
+-    auto source = std::make_shared<PluginSource>(PLUGINDIR);
++    auto source = std::make_shared<PluginSource>(pluginDir.string());
+     auto controller = std::make_shared<Controller>(source);
+     GMenuView menu_view (controller);
+     // FIXME: listen for busname-lost
+-- 
+2.47.2
+
diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/default.nix b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/default.nix
new file mode 100644
index 000000000000..974f68ced385
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/default.nix
@@ -0,0 +1,124 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  testers,
+  cmake,
+  cmake-extras,
+  dbus,
+  dbus-test-runner,
+  gettext,
+  glib,
+  gtest,
+  json-glib,
+  lomiri-app-launch,
+  pkg-config,
+  properties-cpp,
+  systemdLibs,
+  ubports-click,
+  valgrind,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lomiri-indicator-transfer-unwrapped";
+  version = "1.2.0";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/core/lomiri-indicator-transfer";
+    tag = finalAttrs.version;
+    hash = "sha256-tho1W3SU92p2o8ZqI55FgWFW7VgwbRMaRrqUlBeO5P4=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  patches = [
+    # Only pass suffix, wrapping will set the prefix under which plugins are collected
+    ./2001-Handle-plugin-location-via-wrapper.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace data/CMakeLists.txt \
+      --replace-fail 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir)' 'pkg_get_variable(SYSTEMD_USER_DIR systemd systemduserunitdir DEFINE_VARIABLES prefix=''${CMAKE_INSTALL_PREFIX})' \
+      --replace-fail '/etc' "\''${CMAKE_INSTALL_SYSCONFDIR}"
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    json-glib
+    lomiri-app-launch
+    properties-cpp
+    systemdLibs
+    ubports-click
+  ];
+
+  nativeCheckInputs = [
+    dbus
+    valgrind
+  ];
+
+  checkInputs = [
+    cmake-extras
+    dbus-test-runner
+    gtest
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "enable_tests" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "enable_lcov" false)
+    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (
+      let
+        disabledTests =
+          [
+            # Errors on untouched code in tests, maybe hasn't been run in awhile by upstream
+            "cppcheck"
+          ]
+          ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+            # https://gitlab.com/ubports/development/core/lomiri-indicator-transfer/-/issues/3
+            "test-multisource"
+          ];
+      in
+      lib.optionalString (lib.lists.length disabledTests > 0) (
+        lib.concatStringsSep ";" [
+          "-E"
+          (lib.strings.escapeShellArg "^(${lib.concatStringsSep "|" disabledTests})")
+        ]
+      )
+    ))
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      # version is major.0.0
+      versionCheck = false;
+    };
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Indicator which shows file/data transfers in the indicator bar";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-indicator-transfer";
+    changelog = "https://gitlab.com/ubports/development/core/lomiri-indicator-transfer/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = lib.teams.lomiri.members;
+    pkgConfigModules = [
+      "lomiri-indicator-transfer"
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
