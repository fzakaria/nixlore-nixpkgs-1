From: "Mark K Gardner" <mkg@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeek: 6.2.1 -> 7.0.7
Date: Tue, 20 May 2025 20:58:30 +0000
Message-ID: <409197.patch.beaafeedf62f@nixpkgs.nixlore.dev>
In-Reply-To: <409197@nixpkgs.nixlore.dev>
References: <409197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409197/commits/beaafeedf62f9334f47ecc048a5d098f02edf578
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changes: https://github.com/zeek/zeek/releases/tag/v7.0.7
- Built with included broker source rather than with
  separately fetched sources as previous package did.
---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 ...clude-path-in-exported-CMake-targets.patch |  75 ------------
 pkgs/by-name/ze/zeek/broker/default.nix       |  97 ----------------
 pkgs/by-name/ze/zeek/fix-installation.patch   |  33 +++---
 pkgs/by-name/ze/zeek/package.nix              | 108 ++++--------------
 5 files changed, 44 insertions(+), 271 deletions(-)
 delete mode 100644 pkgs/by-name/ze/zeek/broker/0001-Fix-include-path-in-exported-CMake-targets.patch
 delete mode 100644 pkgs/by-name/ze/zeek/broker/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 013b5bfe6035..49195671d07d 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -495,6 +495,8 @@
 
 - [`system.stateVersion`](#opt-system.stateVersion) is now validated and must be in the `"YY.MM"` format, ideally corresponding to a prior NixOS release.
 
+- `zeek` has been updated to 7.0.7 LTS.
+
 - [`hardware.xone`](options.html#opt-hardware.xone.enable) will also enable [`hardware.xpad-noone`](options.html#opt-hardware.xpad-noone.enable) to provide Xbox 360 driver by default.
 
 - `services.mysql` now supports easy cluster setup via [`services.mysql.galeraCluster`](#opt-services.mysql.galeraCluster.enable) option.
diff --git a/pkgs/by-name/ze/zeek/broker/0001-Fix-include-path-in-exported-CMake-targets.patch b/pkgs/by-name/ze/zeek/broker/0001-Fix-include-path-in-exported-CMake-targets.patch
deleted file mode 100644
index 07b95960ef85..000000000000
--- a/pkgs/by-name/ze/zeek/broker/0001-Fix-include-path-in-exported-CMake-targets.patch
+++ /dev/null
@@ -1,75 +0,0 @@
-From 889ee4dd9e778511e2fb850e6467f55a331cded9 Mon Sep 17 00:00:00 2001
-From: Tobias Mayer <tobim@fastmail.fm>
-Date: Sun, 13 Nov 2022 19:06:00 +0100
-Subject: [PATCH] Fix include path in exported CMake targets
-
----
- CMakeLists.txt | 23 ++++++++++++++---------
- 1 file changed, 14 insertions(+), 9 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e22b77aa..77a15314 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -209,7 +209,6 @@ if (CAF_ROOT)
-   else()
-     find_package(CAF REQUIRED COMPONENTS openssl test io core net)
-   endif()
--  list(APPEND LINK_LIBS CAF::core CAF::io CAF::net)
-   set(BROKER_USE_EXTERNAL_CAF ON)
- else ()
-   message(STATUS "Using bundled CAF")
-@@ -243,22 +242,18 @@ endif ()
- 
- # Make sure there are no old header versions on disk.
- install(
--  CODE "MESSAGE(STATUS \"Removing: ${CMAKE_INSTALL_PREFIX}/include/broker\")"
--  CODE "file(REMOVE_RECURSE \"${CMAKE_INSTALL_PREFIX}/include/broker\")")
-+  CODE "MESSAGE(STATUS \"Removing: ${CMAKE_FULL_INSTALL_INCLUDEDIR}/broker\")"
-+  CODE "file(REMOVE_RECURSE \"${CMAKE_FULL_INSTALL_INCLUDEDIR}/broker\")")
- 
- # Install all headers except the files from broker/internal.
- install(DIRECTORY include/broker
--        DESTINATION include
-+        DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
-         FILES_MATCHING PATTERN "*.hh"
-                        PATTERN "include/broker/internal" EXCLUDE)
- 
--include_directories(BEFORE ${CMAKE_CURRENT_SOURCE_DIR}/include)
--
--include_directories(${CMAKE_CURRENT_BINARY_DIR}/include)
--
- configure_file(${CMAKE_CURRENT_SOURCE_DIR}/src/config.hh.in
-                ${CMAKE_CURRENT_BINARY_DIR}/include/broker/config.hh)
--install(FILES ${CMAKE_CURRENT_BINARY_DIR}/include/broker/config.hh DESTINATION include/broker)
-+install(FILES ${CMAKE_CURRENT_BINARY_DIR}/include/broker/config.hh DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}/broker")
- 
- if (NOT BROKER_EXTERNAL_SQLITE_TARGET)
-   include_directories(BEFORE ${CMAKE_CURRENT_SOURCE_DIR}/3rdparty)
-@@ -360,6 +355,11 @@ if (ENABLE_SHARED)
-                         OUTPUT_NAME broker)
-   target_link_libraries(broker PUBLIC ${LINK_LIBS})
-   target_link_libraries(broker PRIVATE CAF::core CAF::io CAF::net)
-+  target_include_directories(
-+    broker PUBLIC
-+      $<BUILD_INTERFACE:${CMAKE_CURRENT_BINARY_DIR}/include>
-+      $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
-+      $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
-   install(TARGETS broker
-           EXPORT BrokerTargets
-           DESTINATION ${CMAKE_INSTALL_LIBDIR})
-@@ -373,6 +373,11 @@ if (ENABLE_STATIC)
-   endif()
-   target_link_libraries(broker_static PUBLIC ${LINK_LIBS})
-   target_link_libraries(broker_static PRIVATE CAF::core CAF::io CAF::net)
-+  target_include_directories(
-+    broker_static PUBLIC
-+      $<BUILD_INTERFACE:${CMAKE_CURRENT_BINARY_DIR}/include>
-+      $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
-+      $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
-   install(TARGETS broker_static
-           EXPORT BrokerTargets
-           DESTINATION ${CMAKE_INSTALL_LIBDIR})
--- 
-2.38.1
-
diff --git a/pkgs/by-name/ze/zeek/broker/default.nix b/pkgs/by-name/ze/zeek/broker/default.nix
deleted file mode 100644
index bd2591019582..000000000000
--- a/pkgs/by-name/ze/zeek/broker/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  python3,
-  caf,
-  openssl,
-}:
-let
-  inherit (stdenv.hostPlatform) isStatic;
-
-  src-cmake = fetchFromGitHub {
-    owner = "zeek";
-    repo = "cmake";
-    rev = "1be78cc8a889d95db047f473a0f48e0baee49f33";
-    hash = "sha256-zcXWP8CHx0RSDGpRTrYD99lHlqSbvaliXrtFowPfhBk=";
-  };
-  src-3rdparty = fetchFromGitHub {
-    owner = "zeek";
-    repo = "zeek-3rdparty";
-    rev = "eb87829547270eab13c223e6de58b25bc9a0282e";
-    hash = "sha256-AVaKcRjF5ZiSR8aPSLBzSTeWVwGWW/aSyQJcN0Yhza0=";
-  };
-  caf' = caf.overrideAttrs (old: {
-    version = "unstable-2024-01-07-zeek";
-    src = fetchFromGitHub {
-      owner = "zeek";
-      repo = "actor-framework";
-      rev = "e3048cdd13e085c97870a55eb1f9de04e25320f3";
-      hash = "sha256-uisoYXiZbFQa/TfWGRrCJ23MX4bg8Ds86ffC8sZSRNQ=";
-    };
-    cmakeFlags = old.cmakeFlags ++ [
-      "-DCAF_ENABLE_TESTING=OFF"
-    ];
-    doCheck = false;
-  });
-in
-stdenv.mkDerivation rec {
-  pname = "zeek-broker";
-  version = "6.2.0";
-  outputs = [
-    "out"
-    "py"
-  ];
-
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "zeek";
-    repo = "broker";
-    rev = "v${version}";
-    hash = "sha256-SG5TzozKvYc7qcEPJgiEtsxgzdZbbJt90lmuUbCPyv0=";
-  };
-  postUnpack = ''
-    rmdir $sourceRoot/cmake $sourceRoot/3rdparty
-    ln -s ${src-cmake} ''${sourceRoot}/cmake
-    ln -s ${src-3rdparty} ''${sourceRoot}/3rdparty
-
-    # Refuses to build the bindings unless this file is present, but never
-    # actually uses it.
-    touch $sourceRoot/bindings/python/3rdparty/pybind11/CMakeLists.txt
-  '';
-
-  patches = [
-    ./0001-Fix-include-path-in-exported-CMake-targets.patch
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace bindings/python/CMakeLists.txt --replace " -u -r" ""
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    python3
-  ];
-  buildInputs = [
-    openssl
-    python3.pkgs.pybind11
-  ];
-  propagatedBuildInputs = [ caf' ];
-
-  cmakeFlags = [
-    "-DCAF_ROOT=${caf'}"
-    "-DENABLE_STATIC_ONLY:BOOL=${if isStatic then "ON" else "OFF"}"
-    "-DPY_MOD_INSTALL_DIR=${placeholder "py"}/${python3.sitePackages}/"
-  ];
-
-  meta = with lib; {
-    description = "Zeek's Messaging Library";
-    mainProgram = "broker-benchmark";
-    homepage = "https://github.com/zeek/broker";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ tobim ];
-  };
-}
diff --git a/pkgs/by-name/ze/zeek/fix-installation.patch b/pkgs/by-name/ze/zeek/fix-installation.patch
index 135e8c314678..6ce1f2eba5b8 100644
--- a/pkgs/by-name/ze/zeek/fix-installation.patch
+++ b/pkgs/by-name/ze/zeek/fix-installation.patch
@@ -1,8 +1,6 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 4d3da0c90..d37931c1b 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -508,11 +508,6 @@ if (NOT MSVC)
+--- a/CMakeLists.txt	2025-05-09 10:31:30.000000000 -0400
++++ b/CMakeLists.txt	2025-05-15 13:19:25.194110799 -0400
+@@ -553,11 +553,6 @@
      set(HAVE_SUPERVISOR true)
  endif ()
  
@@ -14,21 +12,20 @@ index 4d3da0c90..d37931c1b 100644
  configure_file(cmake_templates/zeek-path-dev.in ${CMAKE_CURRENT_BINARY_DIR}/zeek-path-dev)
  
  file(
-@@ -1201,7 +1201,7 @@ if (INSTALL_ZKG)
+@@ -1271,8 +1266,8 @@
                     ${CMAKE_CURRENT_BINARY_DIR}/zkg-config @ONLY)
  
      install(DIRECTORY DESTINATION var/lib/zkg)
 -    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/zkg-config DESTINATION ${ZEEK_ZKG_CONFIG_DIR}
-+    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/zkg-config DESTINATION ${CMAKE_INSTALL_PREFIX}/etc/zeek/zkg
-             RENAME config)
+-            RENAME config)
++    install(FILES ${CMAKE_CURRENT_BINARY_DIR}/zkg-config DESTINATION
++            ${CMAKE_INSTALL_PREFIX}/etc/zeek/zkg RENAME config)
  endif ()
  
-Submodule auxil/zeekctl contains modified content
-diff --git a/auxil/zeekctl/CMakeLists.txt b/auxil/zeekctl/CMakeLists.txt
-index 1ebe7c2..1435509 100644
---- a/auxil/zeekctl/CMakeLists.txt
-+++ b/auxil/zeekctl/CMakeLists.txt
-@@ -9,7 +9,7 @@ file(STRINGS "${CMAKE_CURRENT_SOURCE_DIR}/VERSION" VERSION LIMIT_COUNT 1)
+ # ##############################################################################
+--- a/auxil/zeekctl/CMakeLists.txt	2025-05-09 10:31:35.000000000 -0400
++++ b/auxil/zeekctl/CMakeLists.txt	2025-05-15 13:26:10.649360202 -0400
+@@ -9,7 +9,7 @@
  set(PREFIX "${CMAKE_INSTALL_PREFIX}")
  set(LIBDIR "${CMAKE_INSTALL_FULL_LIBDIR}")
  set(ZEEKSCRIPTDIR "${ZEEK_SCRIPT_INSTALL_PATH}")
@@ -37,7 +34,7 @@ index 1ebe7c2..1435509 100644
  
  ########################################################################
  ## Dependency Configuration
-@@ -186,38 +186,9 @@ else ()
+@@ -186,41 +186,10 @@
      set(LOGS ${VAR}/logs)
  endif ()
  
@@ -56,6 +53,8 @@ index 1ebe7c2..1435509 100644
 -            DIRECTORY_PERMISSIONS ${perms})
 -    install(DIRECTORY DESTINATION ${SPOOL}/brokerstore
 -            DIRECTORY_PERMISSIONS ${perms})
+-    install(DIRECTORY DESTINATION ${SPOOL}/extract_files
+-            DIRECTORY_PERMISSIONS ${perms})
 -    install(DIRECTORY DESTINATION ${LOGS}
 -            DIRECTORY_PERMISSIONS ${perms})
 -    set(EMPTY_WORLD_DIRS
@@ -65,6 +64,7 @@ index 1ebe7c2..1435509 100644
 -    install(DIRECTORY DESTINATION ${SPOOL})
 -    install(DIRECTORY DESTINATION ${SPOOL}/tmp)
 -    install(DIRECTORY DESTINATION ${SPOOL}/brokerstore)
+-    install(DIRECTORY DESTINATION ${SPOOL}/extract_files)
 -    install(DIRECTORY DESTINATION ${LOGS})
 -endif ()
 -
@@ -73,7 +73,8 @@ index 1ebe7c2..1435509 100644
 -install(FILES ${CMAKE_CURRENT_BINARY_DIR}/zeekctl-config.sh DESTINATION ${SPOOL})
 -InstallSymlink(${SPOOL}/zeekctl-config.sh
 -               ${PREFIX}/share/zeekctl/scripts/zeekctl-config.sh)
-+install(FILES ${CMAKE_CURRENT_BINARY_DIR}/zeekctl-config.sh DESTINATION ${PREFIX}/share/zeekctl/scripts)
++install(FILES ${CMAKE_CURRENT_BINARY_DIR}/zeekctl-config.sh DESTINATION
++        ${PREFIX}/share/zeekctl/scripts)
  
  # A couple of configuration options that are needed are placed in here.
  configure_file(etc/zeekctl.cfg.in
diff --git a/pkgs/by-name/ze/zeek/package.nix b/pkgs/by-name/ze/zeek/package.nix
index 67bf7bbb9b1f..3e8571b70eab 100644
--- a/pkgs/by-name/ze/zeek/package.nix
+++ b/pkgs/by-name/ze/zeek/package.nix
@@ -1,95 +1,43 @@
-{
-  lib,
-  stdenv,
-  callPackage,
-  fetchurl,
-  cmake,
-  flex,
-  bison,
-  openssl,
-  libkqueue,
-  libpcap,
-  zlib,
-  file,
-  curl,
-  libmaxminddb,
-  gperftools,
-  python3,
-  swig,
-  gettext,
-  coreutils,
-  ncurses,
-}:
+{ lib, stdenv, callPackage, fetchurl, cmake, flex, bison, openssl, libkqueue
+, libpcap, zlib, file, curl, libmaxminddb, gperftools, python3, swig, gettext
+, coreutils, ncurses, }:
 
-let
-  broker = callPackage ./broker { };
-  python = python3.withPackages (p: [
-    p.gitpython
-    p.semantic-version
-  ]);
-in
-stdenv.mkDerivation rec {
+let python = python3.withPackages (p: [ p.gitpython p.semantic-version ]);
+in stdenv.mkDerivation rec {
   pname = "zeek";
-  version = "6.2.1";
+  version = "7.0.7";
 
   src = fetchurl {
     url = "https://download.zeek.org/zeek-${version}.tar.gz";
-    hash = "sha256-ZOOlK9mfZVrfxvgFREgqcRcSs18EMpADD8Y4Ev391Bw=";
+    hash = "sha256-jrB8+3O5dtkr3LzjcFFmegcrgyOrWdwbK/RrdnA3ZcA=";
   };
 
   strictDeps = true;
 
-  patches = [
-    ./fix-installation.patch
-  ];
+  patches = [ ./fix-installation.patch ];
 
-  nativeBuildInputs = [
-    bison
-    cmake
-    file
-    flex
-    python
-    swig
-  ];
+  nativeBuildInputs = [ bison cmake file flex python swig ];
 
   buildInputs =
-    [
-      broker
-      curl
-      gperftools
-      libmaxminddb
-      libpcap
-      ncurses
-      openssl
-      zlib
-      python
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      libkqueue
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      gettext
-    ];
+    [ curl gperftools libmaxminddb libpcap ncurses openssl zlib python ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ libkqueue ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ gettext ];
 
   postPatch = ''
     patchShebangs ./ci/collect-repo-info.py
     patchShebangs ./auxil/spicy/scripts
   '';
 
-  cmakeFlags =
-    [
-      "-DBroker_ROOT=${broker}"
-      "-DENABLE_PERFTOOLS=true"
-      "-DINSTALL_AUX_TOOLS=true"
-      "-DZEEK_ETC_INSTALL_DIR=/etc/zeek"
-      "-DZEEK_LOG_DIR=/var/log/zeek"
-      "-DZEEK_STATE_DIR=/var/lib/zeek"
-      "-DZEEK_SPOOL_DIR=/var/spool/zeek"
-      "-DDISABLE_JAVASCRIPT=ON"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "-DLIBKQUEUE_ROOT_DIR=${libkqueue}"
-    ];
+  cmakeFlags = [
+    "-DENABLE_PERFTOOLS=true"
+    "-DINSTALL_AUX_TOOLS=true"
+    "-DZEEK_ETC_INSTALL_DIR=/etc/zeek"
+    "-DZEEK_LOG_DIR=/var/log/zeek"
+    "-DZEEK_STATE_DIR=/var/lib/zeek"
+    "-DZEEK_SPOOL_DIR=/var/spool/zeek"
+    "-DDISABLE_JAVASCRIPT=ON"
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux
+    [ "-DLIBKQUEUE_ROOT_DIR=${libkqueue}" ];
 
   postInstall = ''
     for file in $out/share/zeek/base/frameworks/notice/actions/pp-alarms.zeek $out/share/zeek/base/frameworks/notice/main.zeek; do
@@ -103,19 +51,13 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  passthru = {
-    inherit broker;
-  };
-
   meta = with lib; {
-    description = "Network analysis framework much different from a typical IDS";
+    description =
+      "Network analysis framework much different from a typical IDS";
     homepage = "https://www.zeek.org";
     changelog = "https://github.com/zeek/zeek/blob/v${version}/CHANGES";
     license = licenses.bsd3;
-    maintainers = with maintainers; [
-      pSub
-      tobim
-    ];
+    maintainers = with maintainers; [ pSub tobim ];
     platforms = platforms.unix;
   };
 }
