From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lomiri.lomiri-indicator-location: init at 25.2.7
Date: Wed, 19 Feb 2025 00:08:56 +0000
Message-ID: <383205.patch.a38ac9ae4cf0@nixpkgs.nixlore.dev>
In-Reply-To: <383205@nixpkgs.nixlore.dev>
References: <383205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383205/commits/a38ac9ae4cf0213f1c4f4cc8d87f44638b5d6898
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ayatana-indicators.nix            |  1 +
 pkgs/desktops/lomiri/default.nix              |  1 +
 ...eLists.txt-Use-system-provided-gtest.patch | 67 +++++++++++++
 .../lomiri-indicator-location/default.nix     | 99 +++++++++++++++++++
 4 files changed, 168 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-indicator-location/1001-CMakeLists.txt-Use-system-provided-gtest.patch
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-indicator-location/default.nix

diff --git a/nixos/tests/ayatana-indicators.nix b/nixos/tests/ayatana-indicators.nix
index 3c11740ae036..3cc167522b77 100644
--- a/nixos/tests/ayatana-indicators.nix
+++ b/nixos/tests/ayatana-indicators.nix
@@ -42,6 +42,7 @@ in
             ayatana-indicator-sound
           ]
           ++ (with pkgs.lomiri; [
+            lomiri-indicator-location
             lomiri-indicator-network
             lomiri-telephony-service
           ]);
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index d5bb64b2893b..5e2d07679dac 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -63,6 +63,7 @@ let
       hfd-service = callPackage ./services/hfd-service { };
       lomiri-download-manager = callPackage ./services/lomiri-download-manager { };
       lomiri-history-service = callPackage ./services/lomiri-history-service { };
+      lomiri-indicator-location = callPackage ./services/lomiri-indicator-location { };
       lomiri-indicator-network = callPackage ./services/lomiri-indicator-network { };
       lomiri-polkit-agent = callPackage ./services/lomiri-polkit-agent { };
       lomiri-telephony-service = callPackage ./services/lomiri-telephony-service { };
diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-location/1001-CMakeLists.txt-Use-system-provided-gtest.patch b/pkgs/desktops/lomiri/services/lomiri-indicator-location/1001-CMakeLists.txt-Use-system-provided-gtest.patch
new file mode 100644
index 000000000000..055c77e743c4
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-location/1001-CMakeLists.txt-Use-system-provided-gtest.patch
@@ -0,0 +1,67 @@
+From 5f65a988af0fc71ec249322e0b80c017ec08c47e Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Wed, 19 Feb 2025 17:13:51 +0100
+Subject: [PATCH] CMakeLists.txt: Use system-provided gtest
+
+Instead of manually building a gtest library from sources provided outside of the repository, just ask for the libraries directly
+---
+ CMakeLists.txt       |  4 +---
+ tests/CMakeLists.txt | 18 ++++--------------
+ 2 files changed, 5 insertions(+), 17 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 12e545a..7df757b 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -47,9 +47,7 @@ set (CC_WARNING_ARGS " -Wall -Wextra -Wno-missing-field-initializers")
+ 
+ # testing & coverage
+ if (${enable_tests})
+-  set (GTEST_SOURCE_DIR /usr/src/gtest/src)
+-  set (GTEST_INCLUDE_DIR ${GTEST_SOURCE_DIR}/..)
+-  set (GTEST_LIBS -lpthread)
++  find_package (GTest REQUIRED)
+   enable_testing ()
+   if (${enable_lcov})
+     include(GCov)
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 18ddcb5..052b6ad 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -1,14 +1,4 @@
+ 
+-###
+-###  Google Test Framework
+-###
+-
+-add_library (gtest STATIC
+-             ${GTEST_SOURCE_DIR}/gtest-all.cc
+-             ${GTEST_SOURCE_DIR}/gtest_main.cc)
+-set_target_properties (gtest PROPERTIES INCLUDE_DIRECTORIES ${INCLUDE_DIRECTORIES} ${GTEST_INCLUDE_DIR})
+-set_target_properties (gtest PROPERTIES COMPILE_FLAGS ${COMPILE_FLAGS} -w)
+-
+ ###
+ ###  General setup
+ ###
+@@ -27,14 +17,14 @@ set (TEST_NAME phone-test)
+ add_executable (${TEST_NAME} ${TEST_NAME}.cc)
+ add_test (${TEST_NAME} ${TEST_NAME})
+ add_dependencies (${TEST_NAME} ${SERVICE_LIB})
+-target_link_libraries (${TEST_NAME} ${SERVICE_LIB} gtest ${SERVICE_DEPS_LIBRARIES} ${GTEST_LIBS})
++target_link_libraries (${TEST_NAME} ${SERVICE_LIB} GTest::gtest GTest::gtest_main ${SERVICE_DEPS_LIBRARIES})
+ 
+ ###
+ ###  globals
+ ###
+ 
+ #set_property (TARGET ${ALL_TESTS}
+-#              APPEND PROPERTY LINK_LIBRARIES libindicator-location-service gtest ${GTEST_LIBS} ${GCOV_LIBS})
++#              APPEND PROPERTY LINK_LIBRARIES libindicator-location-service GTest::gtest GTest::gtest_main ${GCOV_LIBS})
+ #
+-#set_property (TARGET ${ALL_TESTS} gtest
+-#              APPEND PROPERTY INCLUDE_DIRECTORIES ${CMAKE_SOURCE_DIR} ${SERVICE_INCLUDE_DIRS} ${GTEST_INCLUDE_DIR})
++#set_property (TARGET ${ALL_TESTS}
++#              APPEND PROPERTY INCLUDE_DIRECTORIES ${CMAKE_SOURCE_DIR} ${SERVICE_INCLUDE_DIRS})
+-- 
+2.47.2
+
diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-location/default.nix b/pkgs/desktops/lomiri/services/lomiri-indicator-location/default.nix
new file mode 100644
index 000000000000..d65d285c9d21
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-location/default.nix
@@ -0,0 +1,99 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  fetchpatch,
+  gitUpdater,
+  nixosTests,
+  cmake,
+  dbus,
+  gettext,
+  glib,
+  gtest,
+  lomiri-app-launch,
+  lomiri-url-dispatcher,
+  pkg-config,
+  properties-cpp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lomiri-indicator-location";
+  version = "25.2.7";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/core/lomiri-indicator-location";
+    tag = finalAttrs.version;
+    hash = "sha256-h7OydajP1b6HNd3pX6ypMGXyVr0MZavUOwmFdfe4LbE=";
+  };
+
+  patches = [
+    # Remove when version > 25.2.7
+    (fetchpatch {
+      name = "0001-lomiri-indicator-location-ayatana-namespace.patch";
+      url = "https://gitlab.com/ubports/development/core/lomiri-indicator-location/-/commit/1addd53f49215d1004e2d392b79f91d270603792.patch";
+      hash = "sha256-GHnRbylfjhdz49FeRfSZEwsBwjCab9c4QY4V4h1VIl0=";
+    })
+
+    # Remove when https://gitlab.com/ubports/development/core/lomiri-indicator-location/-/merge_requests/33 merged & in release
+    ./1001-CMakeLists.txt-Use-system-provided-gtest.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace data/CMakeLists.txt \
+      --replace-fail '/etc' "$out/etc" \
+      --replace-fail '/usr' "$out"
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
+    lomiri-app-launch
+    lomiri-url-dispatcher
+    properties-cpp
+  ];
+
+  nativeCheckInputs = [
+    dbus
+  ];
+
+  checkInputs = [
+    gtest
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "enable_tests" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "enable_lcov" false)
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  # Involves D-Bus
+  enableParallelChecking = false;
+
+  passthru = {
+    ayatana-indicators = {
+      lomiri-indicator-location = [ "lomiri" ];
+    };
+    tests = {
+      vm = nixosTests.ayatana-indicators;
+    };
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Indicator controlling access to physical location data";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-indicator-location";
+    changelog = "https://gitlab.com/ubports/development/core/lomiri-indicator-location/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+  };
+})
