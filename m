From: "Conroy Cheers" <cheers.conroy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenoh-c: init at 1.0.2
Date: Sat, 16 Nov 2024 13:05:11 +0000
Message-ID: <356460.patch.c50496360496@nixpkgs.nixlore.dev>
In-Reply-To: <356460@nixpkgs.nixlore.dev>
References: <356460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356460/commits/c5049636049629a8a391e98f7e58bc37242a5e49
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-c/package.nix           | 65 +++++++++++++
 .../patches/cmake-absolute-install-path.patch | 94 +++++++++++++++++++
 2 files changed, 159 insertions(+)
 create mode 100644 pkgs/by-name/ze/zenoh-c/package.nix
 create mode 100644 pkgs/by-name/ze/zenoh-c/patches/cmake-absolute-install-path.patch

diff --git a/pkgs/by-name/ze/zenoh-c/package.nix b/pkgs/by-name/ze/zenoh-c/package.nix
new file mode 100644
index 000000000000..c47b4f910b6e
--- /dev/null
+++ b/pkgs/by-name/ze/zenoh-c/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  cmake,
+  rustPlatform,
+  rustc,
+  cargo,
+
+  # flags
+  enableSharedMemory ? true,
+  enableUnstableApi ? true,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zenoh-c";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "eclipse-zenoh";
+    repo = "zenoh-c";
+    rev = "refs/tags/${version}";
+    hash = "sha256-z+Q5GYLo8Xrf3MDALc8SUXshG1HNFSouCHrkb42BOAo=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+  ];
+
+  patches = [
+    # https://github.com/eclipse-zenoh/zenoh-c/pull/815
+    (fetchpatch {
+      name = "do-not-hardcode-linker-path.patch";
+      url = "https://github.com/eclipse-zenoh/zenoh-c/commit/e90b3ffe1c3bee9a99a743913233eaa88b2d92c6.patch";
+      hash = "sha256-JjG2tNU9NWna7lKyoQPTwM0NrXDDH0SjRDK+YoRJZUU=";
+    })
+    ./patches/cmake-absolute-install-path.patch
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ZENOHC_BUILD_WITH_SHARED_MEMORY" enableSharedMemory)
+    (lib.cmakeBool "ZENOHC_BUILD_WITH_UNSTABLE_API" enableUnstableApi)
+  ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-Gk6f5MpXjz2ip6lX5pfgtx0OScd5lv7U5IyJFkVv1EM=";
+  };
+
+  meta = {
+    description = "C bindings for the Zenoh pub/sub/query protocol";
+    homepage = "https://zenoh.io";
+    license = with lib.licenses; [
+      asl20
+      epl20
+    ];
+    platform = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/ze/zenoh-c/patches/cmake-absolute-install-path.patch b/pkgs/by-name/ze/zenoh-c/patches/cmake-absolute-install-path.patch
new file mode 100644
index 000000000000..a0ce3910aa4f
--- /dev/null
+++ b/pkgs/by-name/ze/zenoh-c/patches/cmake-absolute-install-path.patch
@@ -0,0 +1,94 @@
+diff --git a/install/CMakeLists.txt b/install/CMakeLists.txt
+index b770e3c..f48d16e 100644
+--- a/install/CMakeLists.txt
++++ b/install/CMakeLists.txt
+@@ -4,7 +4,7 @@ message(STATUS "zenoh-c install")
+ # Installation
+ # For debug configuration installs libraries with 'd' added to filename
+ #
+-status_print(CMAKE_INSTALL_PREFIX)
++status_print(CMAKE_INSTALL_FULL_PREFIX)
+ 
+ include(GNUInstallDirs)
+ include(CMakePackageConfigHelpers)
+@@ -15,15 +15,15 @@ function(install_zenohc_lib configurations property_postfix package_name)
+     get_filename_component(DYLIB ${dylib_path} NAME)
+     get_filename_component(IMPLIB "${implib_path}" NAME)
+     # On Windows .dll need to be installed in ${CMAKE_INSTALL_BINDIR}, 
+-    # while on Linux and macOS .so and .dylib need to be installed in ${CMAKE_INSTALL_LIBDIR}
++    # while on Linux and macOS .so and .dylib need to be installed in ${CMAKE_INSTALL_FULL_LIBDIR}
+     if(WIN32)
+-        set(ZENOHC_INSTALL_DYLIBDIR ${CMAKE_INSTALL_BINDIR})
++        set(ZENOHC_INSTALL_FULL_DYLIBDIR ${CMAKE_INSTALL_FULL_BINDIR})
+     else()
+-        set(ZENOHC_INSTALL_DYLIBDIR ${CMAKE_INSTALL_LIBDIR})
++        set(ZENOHC_INSTALL_FULL_DYLIBDIR ${CMAKE_INSTALL_FULL_LIBDIR})
+     endif()
+-    install(FILES ${dylib_path} DESTINATION ${ZENOHC_INSTALL_DYLIBDIR} CONFIGURATIONS ${configurations} COMPONENT lib)
++    install(FILES ${dylib_path} DESTINATION ${ZENOHC_INSTALL_FULL_DYLIBDIR} CONFIGURATIONS ${configurations} COMPONENT lib)
+     if(DEFINED implib_path)
+-        install(FILES ${implib_path} DESTINATION ${CMAKE_INSTALL_LIBDIR} CONFIGURATIONS ${configurations} COMPONENT lib)
++        install(FILES ${implib_path} DESTINATION ${CMAKE_INSTALL_FULL_LIBDIR} CONFIGURATIONS ${configurations} COMPONENT lib)
+     endif()
+     if((APPLE OR UNIX))
+         get_filename_component(LIBNAME ${DYLIB} NAME_WE)
+diff --git a/install/PackageConfig.cmake.in b/install/PackageConfig.cmake.in
+index 1327236..3f13ae8 100644
+--- a/install/PackageConfig.cmake.in
++++ b/install/PackageConfig.cmake.in
+@@ -16,15 +16,6 @@
+ 
+ set(ZENOHC_BUILD_WITH_UNSTABLE_API @ZENOHC_BUILD_WITH_UNSTABLE_API@)
+ set(ZENOHC_BUILD_WITH_SHARED_MEMORY @ZENOHC_BUILD_WITH_SHARED_MEMORY@)
+-# Compute the installation prefix relative to this file.
+-get_filename_component(_IMPORT_PREFIX "${CMAKE_CURRENT_LIST_FILE}" PATH)
+-get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
+-get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
+-get_filename_component(_IMPORT_PREFIX "${_IMPORT_PREFIX}" PATH)
+-if(_IMPORT_PREFIX STREQUAL "/")
+-  set(_IMPORT_PREFIX "")
+-endif()
+-
+ 
+ if(NOT TARGET __zenohc_shared)
+     add_library(__zenohc_shared SHARED IMPORTED GLOBAL)
+@@ -32,11 +23,11 @@ if(NOT TARGET __zenohc_shared)
+     set_target_properties(__zenohc_shared PROPERTIES
+         IMPORTED_NO_SONAME TRUE
+         INTERFACE_COMPILE_DEFINITION ZENOHC_DYN_LIB
+-        IMPORTED_LOCATION "${_IMPORT_PREFIX}/@ZENOHC_INSTALL_DYLIBDIR@/@DYLIB@"
+-        INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/@CMAKE_INSTALL_INCLUDEDIR@"
++        IMPORTED_LOCATION "@ZENOHC_INSTALL_FULL_DYLIBDIR@/@DYLIB@"
++        INTERFACE_INCLUDE_DIRECTORIES "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+     )
+     if(NOT ("@IMPLIB@" STREQUAL ""))
+-        set_property(TARGET __zenohc_shared PROPERTY IMPORTED_IMPLIB "${_IMPORT_PREFIX}/@CMAKE_INSTALL_LIBDIR@/@IMPLIB@")
++        set_property(TARGET __zenohc_shared PROPERTY IMPORTED_IMPLIB "@CMAKE_INSTALL_FULL_LIBDIR@/@IMPLIB@")
+     endif()
+ endif()
+ if(NOT TARGET __zenohc_static)
+@@ -44,8 +35,8 @@ if(NOT TARGET __zenohc_static)
+     add_library(zenohc::static ALIAS __zenohc_static)
+     target_link_libraries(__zenohc_static INTERFACE @NATIVE_STATIC_LIBS@)
+     set_target_properties(__zenohc_static PROPERTIES
+-        IMPORTED_LOCATION "${_IMPORT_PREFIX}/@CMAKE_INSTALL_LIBDIR@/@STATICLIB@"
+-        INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/@CMAKE_INSTALL_INCLUDEDIR@"
++        IMPORTED_LOCATION "@CMAKE_INSTALL_FULL_LIBDIR@/@STATICLIB@"
++        INTERFACE_INCLUDE_DIRECTORIES "@CMAKE_INSTALL_FULL_INCLUDEDIR@"
+     )
+ endif()
+ 
+diff --git a/install/zenohc.pc.in b/install/zenohc.pc.in
+index c756cc7..1b7299f 100644
+--- a/install/zenohc.pc.in
++++ b/install/zenohc.pc.in
+@@ -4,5 +4,5 @@ Name: @PROJECT_NAME@
+ Description: @CMAKE_PROJECT_DESCRIPTION@
+ URL: @CMAKE_PROJECT_HOMEPAGE_URL@
+ Version: @PROJECT_VERSION@
+-Cflags: -I${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
+-Libs: -L${prefix}/@CMAKE_INSTALL_LIBDIR@ -l@LIBNAME@
+\ No newline at end of file
++Cflags: -I@CMAKE_INSTALL_FULL_INCLUDEDIR@
++Libs: -L@CMAKE_INSTALL_FULL_LIBDIR@ -l@LIBNAME@
+\ No newline at end of file
