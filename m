From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lomiri.lomiri-location-service: init at 3.3.0
Date: Wed, 19 Feb 2025 00:08:58 +0000
Message-ID: <383205.patch.c251a3f53b98@nixpkgs.nixlore.dev>
In-Reply-To: <383205@nixpkgs.nixlore.dev>
References: <383205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383205/commits/c251a3f53b98be5d9503b6df69a11f7aac6bc17b
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |   1 +
 ...Switch-to-upstream-glog-CMake-module.patch | 222 ++++++++++++++++++
 .../lomiri-location-service/default.nix       | 182 ++++++++++++++
 3 files changed, 405 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-location-service/1001-treewide-Switch-to-upstream-glog-CMake-module.patch
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-location-service/default.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 5e2d07679dac..66ba9fb86e53 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -65,6 +65,7 @@ let
       lomiri-history-service = callPackage ./services/lomiri-history-service { };
       lomiri-indicator-location = callPackage ./services/lomiri-indicator-location { };
       lomiri-indicator-network = callPackage ./services/lomiri-indicator-network { };
+      lomiri-location-service = callPackage ./services/lomiri-location-service { };
       lomiri-polkit-agent = callPackage ./services/lomiri-polkit-agent { };
       lomiri-telephony-service = callPackage ./services/lomiri-telephony-service { };
       lomiri-thumbnailer = callPackage ./services/lomiri-thumbnailer { };
diff --git a/pkgs/desktops/lomiri/services/lomiri-location-service/1001-treewide-Switch-to-upstream-glog-CMake-module.patch b/pkgs/desktops/lomiri/services/lomiri-location-service/1001-treewide-Switch-to-upstream-glog-CMake-module.patch
new file mode 100644
index 000000000000..61502f5d6577
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-location-service/1001-treewide-Switch-to-upstream-glog-CMake-module.patch
@@ -0,0 +1,222 @@
+From 6e3469dc52ecf82a74d80e24dfc905bdd101f40c Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Wed, 19 Feb 2025 17:50:37 +0100
+Subject: [PATCH] treewide: Switch to upstream glog CMake module
+
+---
+ CMakeLists.txt                                     |  4 +---
+ cmake/FindGLog.cmake                               | 14 --------------
+ examples/standalone/connectivity/CMakeLists.txt    |  5 ++---
+ examples/standalone/connectivity/FindGLog.cmake    | 14 --------------
+ .../com/lomiri/location/CMakeLists.txt             | 10 +++++-----
+ .../lomiri/location/providers/dummy/CMakeLists.txt |  4 ++++
+ .../lomiri/location/providers/gps/CMakeLists.txt   |  2 +-
+ .../location/providers/remote/CMakeLists.txt       |  5 +++++
+ .../location/providers/skyhook/CMakeLists.txt      |  1 +
+ 9 files changed, 19 insertions(+), 40 deletions(-)
+ delete mode 100644 cmake/FindGLog.cmake
+ delete mode 100644 examples/standalone/connectivity/FindGLog.cmake
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 45e6d70..09b487b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -25,14 +25,13 @@ option (ENABLE_TRUST_STORE "Enable support for trust-store" ON)
+ 
+ include(cmake/EnableCoverageReport.cmake)
+ include(cmake/FindGFlags.cmake)
+-include(cmake/FindGLog.cmake)
+ include(CTest)
+ 
+ include(GNUInstallDirs)
+ 
+ find_package(PkgConfig)
+ find_package(Boost COMPONENTS filesystem system program_options)
+-find_package(GLog)
++find_package(glog REQUIRED)
+ find_package(GFlags)
+ find_package(Threads)
+ pkg_check_modules(DBUS dbus-1 REQUIRED)
+@@ -93,7 +92,6 @@ include_directories(
+   ${PROPERTIES_CPP_INCLUDE_DIRS}
+   ${PROCESS_CPP_INCLUDE_DIRS}
+   ${TRUST_STORE_INCLUDE_DIRS}
+-  ${GLog_INCLUDE_DIR}
+   ${GFlags_INCLUDE_DIR}
+ 
+   ${CMAKE_SOURCE_DIR}/include/location_service
+diff --git a/cmake/FindGLog.cmake b/cmake/FindGLog.cmake
+deleted file mode 100644
+index 025daae..0000000
+--- a/cmake/FindGLog.cmake
++++ /dev/null
+@@ -1,14 +0,0 @@
+-if (GLog_INCLUDE_DIR)
+-  # Already in cache, be silent
+-  set(GLog_FIND_QUIETLY TRUE)
+-endif ()
+-
+-find_path(GLog_INCLUDE_DIR glog/logging.h)
+-
+-find_library(GLog_LIBRARY libglog.so
+-             HINTS /usr/lib/arm-linux-gnueabihf/)
+-
+-include(FindPackageHandleStandardArgs)
+-find_package_handle_standard_args(GLog DEFAULT_MSG GLog_LIBRARY GLog_INCLUDE_DIR)
+-
+-mark_as_advanced(GLog_LIBRARY GLog_INCLUDE_DIR)
+diff --git a/examples/standalone/connectivity/CMakeLists.txt b/examples/standalone/connectivity/CMakeLists.txt
+index a018447..859e2ed 100644
+--- a/examples/standalone/connectivity/CMakeLists.txt
++++ b/examples/standalone/connectivity/CMakeLists.txt
+@@ -6,7 +6,7 @@ set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} ${CMAKE_CURRENT_SOURCE_DIR})
+ 
+ set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++11")
+ 
+-find_package(GLog)
++find_package(glog REQUIRED)
+ find_package(PkgConfig)
+ find_package(Threads)
+ 
+@@ -24,7 +24,6 @@ pkg_check_modules(
+ 
+ include_directories(
+   ${DBUS_CPP_INCLUDE_DIRS}
+-  ${GLog_INCLUDE_DIR}
+   ${PROCESS_CPP_INCLUDE_DIRS}
+   ${LOCATION_CONNECTIVITY_INCLUDE_DIRS})
+ 
+@@ -39,7 +38,7 @@ target_link_libraries(
+   ${CMAKE_THREAD_LIBS_INIT}
+ 
+   ${DBUS_CPP_LDFLAGS}
+-  ${GLog_LIBRARY}
++  glog::glog
+   ${PROCESS_CPP_LDFLAGS}
+   ${LOCATION_CONNECTIVITY_LDFLAGS})
+ 
+diff --git a/examples/standalone/connectivity/FindGLog.cmake b/examples/standalone/connectivity/FindGLog.cmake
+deleted file mode 100644
+index 025daae..0000000
+--- a/examples/standalone/connectivity/FindGLog.cmake
++++ /dev/null
+@@ -1,14 +0,0 @@
+-if (GLog_INCLUDE_DIR)
+-  # Already in cache, be silent
+-  set(GLog_FIND_QUIETLY TRUE)
+-endif ()
+-
+-find_path(GLog_INCLUDE_DIR glog/logging.h)
+-
+-find_library(GLog_LIBRARY libglog.so
+-             HINTS /usr/lib/arm-linux-gnueabihf/)
+-
+-include(FindPackageHandleStandardArgs)
+-find_package_handle_standard_args(GLog DEFAULT_MSG GLog_LIBRARY GLog_INCLUDE_DIR)
+-
+-mark_as_advanced(GLog_LIBRARY GLog_INCLUDE_DIR)
+diff --git a/src/location_service/com/lomiri/location/CMakeLists.txt b/src/location_service/com/lomiri/location/CMakeLists.txt
+index bd85444..93237ee 100644
+--- a/src/location_service/com/lomiri/location/CMakeLists.txt
++++ b/src/location_service/com/lomiri/location/CMakeLists.txt
+@@ -128,7 +128,7 @@ target_link_libraries(
+   ${DBUS_LIBRARIES}
+   ${DBUS_CPP_LDFLAGS}
+   ${PROCESS_CPP_LDFLAGS}
+-  ${GLog_LIBRARY}
++  glog::glog
+   ${GFlags_LIBRARY}
+ )
+ 
+@@ -148,7 +148,7 @@ target_link_libraries(
+   ${NET_CPP_LDFLAGS}
+   ${TRUST_STORE_LDFLAGS}
+   ${UBUNTU_PLATFORM_HARDWARE_API_LDFLAGS}
+-  ${GLog_LIBRARY}
++  glog::glog
+   ${GFlags_LIBRARY}
+ )
+ 
+@@ -214,7 +214,7 @@ target_link_libraries(
+   ${Boost_LIBRARIES}
+   ${DBUS_LIBRARIES}
+   ${DBUS_CPP_LIBRARIES}
+-  ${GLog_LIBRARY}
++  glog::glog
+   ${GFlags_LIBRARY}
+ )
+ 
+@@ -228,7 +228,7 @@ target_link_libraries(
+   ${Boost_LIBRARIES}
+   ${DBUS_LIBRARIES}
+   ${DBUS_CPP_LIBRARIES}
+-  ${GLog_LIBRARY}
++  glog::glog
+   ${GFlags_LIBRARY}
+ )
+ 
+@@ -242,7 +242,7 @@ target_link_libraries(
+   ${Boost_LIBRARIES}
+   ${DBUS_LIBRARIES}
+   ${DBUS_CPP_LIBRARIES}
+-  ${GLog_LIBRARY}
++  glog::glog
+   ${GFlags_LIBRARY}
+ )
+ 
+diff --git a/src/location_service/com/lomiri/location/providers/dummy/CMakeLists.txt b/src/location_service/com/lomiri/location/providers/dummy/CMakeLists.txt
+index 91187a9..b7583fa 100644
+--- a/src/location_service/com/lomiri/location/providers/dummy/CMakeLists.txt
++++ b/src/location_service/com/lomiri/location/providers/dummy/CMakeLists.txt
+@@ -6,6 +6,10 @@ add_library(
+   delayed_provider.h
+   delayed_provider.cpp)
+ 
++target_link_libraries(dummy
++  PUBLIC
++  glog::glog)
++
+ set(
+   ENABLED_PROVIDER_TARGETS
+   ${ENABLED_PROVIDER_TARGETS} dummy
+diff --git a/src/location_service/com/lomiri/location/providers/gps/CMakeLists.txt b/src/location_service/com/lomiri/location/providers/gps/CMakeLists.txt
+index e6a1402..6e16229 100644
+--- a/src/location_service/com/lomiri/location/providers/gps/CMakeLists.txt
++++ b/src/location_service/com/lomiri/location/providers/gps/CMakeLists.txt
+@@ -31,7 +31,7 @@ if ((LOCATION_SERVICE_ENABLE_GPS_PROVIDER) AND (UBUNTU_PLATFORM_HARDWARE_API_FOU
+         provider.h
+         provider.cpp)
+ 
+-    target_link_libraries(gps ${UBUNTU_PLATFORM_HARDWARE_API_LDFLAGS})
++    target_link_libraries(gps ${UBUNTU_PLATFORM_HARDWARE_API_LDFLAGS} glog::glog)
+   
+     set(
+       ENABLED_PROVIDER_TARGETS
+diff --git a/src/location_service/com/lomiri/location/providers/remote/CMakeLists.txt b/src/location_service/com/lomiri/location/providers/remote/CMakeLists.txt
+index e526f42..1c3a286 100644
+--- a/src/location_service/com/lomiri/location/providers/remote/CMakeLists.txt
++++ b/src/location_service/com/lomiri/location/providers/remote/CMakeLists.txt
+@@ -3,3 +3,8 @@ add_library(
+     provider.h provider.cpp
+     stub.cpp skeleton.cpp
+ )
++
++target_link_libraries(remote
++    PUBLIC
++    glog::glog
++)
+diff --git a/src/location_service/com/lomiri/location/providers/skyhook/CMakeLists.txt b/src/location_service/com/lomiri/location/providers/skyhook/CMakeLists.txt
+index 0d9013c..36ee45d 100644
+--- a/src/location_service/com/lomiri/location/providers/skyhook/CMakeLists.txt
++++ b/src/location_service/com/lomiri/location/providers/skyhook/CMakeLists.txt
+@@ -23,6 +23,7 @@ if (LOCATION_SERVICE_ENABLE_SKYHOOK_PROVIDER)
+ 
+       ${WPSAPI_LIBRARIES}
+       iw
++      glog::glog
+     )
+ 
+     set(
+-- 
+2.47.2
+
diff --git a/pkgs/desktops/lomiri/services/lomiri-location-service/default.nix b/pkgs/desktops/lomiri/services/lomiri-location-service/default.nix
new file mode 100644
index 000000000000..b0990b48c8e0
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-location-service/default.nix
@@ -0,0 +1,182 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  makeFontsConf,
+  testers,
+  # dbus-cpp not compatible with Boost 1.87
+  # https://gitlab.com/ubports/development/core/lib-cpp/dbus-cpp/-/issues/8
+  boost186,
+  cmake,
+  cmake-extras,
+  dbus,
+  dbus-cpp,
+  dbus-test-runner,
+  doxygen,
+  gettext,
+  gflags,
+  glog,
+  gpsd,
+  graphviz,
+  gtest,
+  json_c,
+  libapparmor,
+  net-cpp,
+  pkg-config,
+  process-cpp,
+  properties-cpp,
+  qtbase,
+  qtlocation,
+  trust-store,
+  wrapQtAppsHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lomiri-location-service";
+  version = "3.3.0";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/core/lomiri-location-service";
+    tag = finalAttrs.version;
+    hash = "sha256-zRRQzKKw72G2Rz8eL3lqjTcFDKC/mNHk+v5zgyiKdvQ=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  patches = [
+    ./1001-treewide-Switch-to-upstream-glog-CMake-module.patch
+  ];
+
+  postPatch =
+    ''
+      substituteInPlace data/CMakeLists.txt \
+        --replace-fail 'DESTINATION /etc' 'DESTINATION ''${CMAKE_INSTALL_SYSCONFDIR}' \
+        --replace-fail 'DESTINATION /lib' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
+        --replace-fail 'DESTINATION /usr/lib' 'DESTINATION ''${CMAKE_INSTALL_LIBDIR}'
+
+      substituteInPlace data/lomiri-location-service-trust-stored.service.in \
+        --replace-fail '@CMAKE_INSTALL_FULL_BINDIR@/trust-stored-skeleton' '${lib.getExe' trust-store "trust-stored-skeleton"}'
+
+      substituteInPlace data/lomiri-location-service{,-connectivity}.pc.in \
+        --replace-fail 'includedir=''${exec_prefix}/include' 'includedir=''${prefix}/include'
+
+      substituteInPlace examples/service/lomiri-location-service.1 \
+        --replace-fail '/usr/bin/lomiri\-location\-service/examples' "''${out//-/\\-}/libexec/examples"
+
+      substituteInPlace qt/position/CMakeLists.txt \
+        --replace-fail 'PLUGIN_INSTALL_LOCATION "''${CMAKE_INSTALL_LIBDIR}/qt5/plugins' 'PLUGIN_INSTALL_LOCATION "${qtbase.qtPluginPrefix}'
+
+      substituteInPlace tests/CMakeLists.txt \
+        --replace-fail 'DESTINATION /usr/libexec' 'DESTINATION ''${CMAKE_INSTALL_LIBEXECDIR}'
+    ''
+    + lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail 'add_subdirectory(tests)' '# add_subdirectory(tests)'
+    '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    doxygen
+    gettext
+    graphviz
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost186
+    dbus
+    dbus-cpp
+    gflags
+    glog
+    gpsd
+    json_c
+    libapparmor
+    net-cpp
+    process-cpp
+    properties-cpp
+    qtbase
+    qtlocation
+    trust-store
+  ];
+
+  nativeCheckInputs = [
+    dbus-test-runner
+  ];
+
+  checkInputs = [
+    cmake-extras
+    gtest
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_TRUST_STORE" true)
+    # This is enabled by default, even if the needed hybris API is not found
+    (lib.cmakeBool "LOCATION_SERVICE_ENABLE_GPS_PROVIDER" false)
+    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (
+      let
+        disabledTests = [
+          # Known-broken tests: https://gitlab.com/ubports/development/core/lomiri-location-service/-/issues/6
+          # Above list is incomplete, check https://gitlab.com/ubports/development/core/lomiri-location-service/-/blob/c7b312a8a0c72df73f5038ffa45cf6bb93ead8c1/debian/rules#L55
+          "acceptance_tests"
+          "ichnaea_reporter_test"
+          "remote_providerd_test"
+          "delayed_service_test"
+          "daemon_and_cli_tests"
+        ];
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
+  # Makes fontconfig produce less noise in logs
+  env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  # Spins up D-Bus
+  enableParallelChecking = false;
+
+  # We don't want these to be installed, this is easier than patching out all the install calls
+  postInstall = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    rm -r $out/libexec/lls-tests
+  '';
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
+    description = "Location service aggregating position/velocity/heading";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-location-service";
+    changelog = "https://gitlab.com/ubports/development/core/lomiri-location-service/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.lgpl3Only;
+    maintainers = lib.teams.lomiri.members;
+    pkgConfigModules = [
+      "lomiri-location-service"
+      "lomiri-location-service-connectivity"
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
