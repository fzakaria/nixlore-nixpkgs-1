From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] fixup! nerfstudio: init at 1.1.2
Date: Mon, 17 Jun 2024 19:20:30 +0000
Message-ID: <320599.patch.cec46d3b0693@nixpkgs.nixlore.dev>
In-Reply-To: <320599@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599/commits/cec46d3b0693f4d3603cd270e234d57b0acccb49
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/directxmath/package.nix       |  36 ++
 ...locatable-target_include_directories.patch | 490 ------------------
 pkgs/by-name/fi/filament/package.nix          |  55 +-
 pkgs/by-name/li/liblzf/package.nix            |  11 +
 ...1-cmake-correct-msgpack-package-name.patch |  25 +
 pkgs/by-name/op/open3d/Findfilament.cmake     |  66 +++
 pkgs/by-name/op/open3d/Findliblzf.cmake       |  18 +
 pkgs/by-name/op/open3d/package.nix            |  30 +-
 pkgs/by-name/uv/uvatlas/package.nix           |  36 ++
 .../libraries/directx-headers/default.nix     |  77 ++-
 pkgs/development/libraries/draco/default.nix  |   5 +-
 11 files changed, 303 insertions(+), 546 deletions(-)
 create mode 100644 pkgs/by-name/di/directxmath/package.nix
 delete mode 100644 pkgs/by-name/fi/filament/0002-cmake-relocatable-target_include_directories.patch
 create mode 100644 pkgs/by-name/op/open3d/0001-cmake-correct-msgpack-package-name.patch
 create mode 100644 pkgs/by-name/op/open3d/Findfilament.cmake
 create mode 100644 pkgs/by-name/op/open3d/Findliblzf.cmake
 create mode 100644 pkgs/by-name/uv/uvatlas/package.nix

diff --git a/pkgs/by-name/di/directxmath/package.nix b/pkgs/by-name/di/directxmath/package.nix
new file mode 100644
index 000000000000..6ed5a1897d5b
--- /dev/null
+++ b/pkgs/by-name/di/directxmath/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  open3d,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "directxmath";
+  version = "2024-02";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "DirectXMath";
+    rev = "feb2024";
+    hash = "sha256-BXiI6h3rGRwDjOXMm6OLSgxXVZJnmAZ4wTFZL2RrwRA=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  # WSL stubs taken from
+  # https://github.com/isl-org/Open3D/blob/ad17a26332d93c0de4bd67218d0134c9deab7b93/3rdparty/uvatlas/uvatlas.cmake#L44-L46
+  postInstall = ''
+    cp ${open3d.src}/3rdparty/uvatlas/sal.h "''${!outputDev}/include/directxmath/"
+  '';
+
+  meta = {
+    description = "DirectXMath is an all inline SIMD C++ linear algebra library for use in games and graphics apps";
+    homepage = "https://github.com/microsoft/DirectXMath";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+    mainProgram = "directxmath";
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/fi/filament/0002-cmake-relocatable-target_include_directories.patch b/pkgs/by-name/fi/filament/0002-cmake-relocatable-target_include_directories.patch
deleted file mode 100644
index 8e2bd47e5cfb..000000000000
--- a/pkgs/by-name/fi/filament/0002-cmake-relocatable-target_include_directories.patch
+++ /dev/null
@@ -1,490 +0,0 @@
-From 9846c94c84c9986855e785833a4d5f8803abd043 Mon Sep 17 00:00:00 2001
-From: Someone Serge <sergei.kozlukov@aalto.fi>
-Date: Sat, 15 Jun 2024 23:33:27 +0000
-Subject: [PATCH 2/2] cmake: relocatable target_include_directories()
-
----
- libs/bluegl/CMakeLists.txt       |  4 ++--
- libs/bluevk/CMakeLists.txt       |  4 ++--
- libs/camutils/CMakeLists.txt     |  4 ++--
- libs/filabridge/CMakeLists.txt   |  4 ++--
- libs/filaflat/CMakeLists.txt     |  4 ++--
- libs/filagui/CMakeLists.txt      |  4 ++--
- libs/filamat/CMakeLists.txt      |  4 ++--
- libs/filamentapp/CMakeLists.txt  |  4 ++--
- libs/filameshio/CMakeLists.txt   |  4 ++--
- libs/geometry/CMakeLists.txt     |  4 ++--
- libs/gltfio/CMakeLists.txt       |  8 ++++----
- libs/ibl/CMakeLists.txt          |  6 +++---
- libs/iblprefilter/CMakeLists.txt |  4 ++--
- libs/image/CMakeLists.txt        |  4 ++--
- libs/imageio/CMakeLists.txt      | 14 +++++++-------
- libs/ktxreader/CMakeLists.txt    |  4 ++--
- libs/matdbg/CMakeLists.txt       |  4 ++--
- libs/math/CMakeLists.txt         |  4 ++--
- libs/mathio/CMakeLists.txt       |  4 ++--
- libs/uberz/CMakeLists.txt        |  4 ++--
- libs/utils/CMakeLists.txt        |  4 ++--
- libs/viewer/CMakeLists.txt       |  2 +-
- 22 files changed, 51 insertions(+), 51 deletions(-)
-
-diff --git a/libs/bluegl/CMakeLists.txt b/libs/bluegl/CMakeLists.txt
-index 02a3676c9..0e9880b72 100644
---- a/libs/bluegl/CMakeLists.txt
-+++ b/libs/bluegl/CMakeLists.txt
-@@ -45,13 +45,13 @@ else()
- endif()
- 
- # specify where our headers are
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- # we're building a library
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
- # specify where the public headers of this library are
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- if (WIN32)
-diff --git a/libs/bluevk/CMakeLists.txt b/libs/bluevk/CMakeLists.txt
-index bc5986e64..2eb626612 100644
---- a/libs/bluevk/CMakeLists.txt
-+++ b/libs/bluevk/CMakeLists.txt
-@@ -19,13 +19,13 @@ else()
-     message(FATAL_ERROR "Platform not supported. BlueVK supports Linux, Android, MacOS X, and Windows.")
- endif()
- 
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
- target_link_libraries(${TARGET} utils math)
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # test_bluevk is not supported on mobile or Windows
-diff --git a/libs/camutils/CMakeLists.txt b/libs/camutils/CMakeLists.txt
-index 97ed05f74..7097a4c87 100644
---- a/libs/camutils/CMakeLists.txt
-+++ b/libs/camutils/CMakeLists.txt
-@@ -24,13 +24,13 @@ set(SRCS
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
- target_link_libraries(${TARGET} PUBLIC math)
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
-diff --git a/libs/filabridge/CMakeLists.txt b/libs/filabridge/CMakeLists.txt
-index 515103320..06e5f961e 100644
---- a/libs/filabridge/CMakeLists.txt
-+++ b/libs/filabridge/CMakeLists.txt
-@@ -18,10 +18,10 @@ set(SRCS
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- target_link_libraries(${TARGET} utils)
-diff --git a/libs/filaflat/CMakeLists.txt b/libs/filaflat/CMakeLists.txt
-index 378c31c8a..d6b586403 100644
---- a/libs/filaflat/CMakeLists.txt
-+++ b/libs/filaflat/CMakeLists.txt
-@@ -18,10 +18,10 @@ set(SRCS
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} ${HDRS} ${SRCS})
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- target_link_libraries(${TARGET} filabridge utils)
-diff --git a/libs/filagui/CMakeLists.txt b/libs/filagui/CMakeLists.txt
-index 55f3d867f..395f287ac 100644
---- a/libs/filagui/CMakeLists.txt
-+++ b/libs/filagui/CMakeLists.txt
-@@ -81,14 +81,14 @@ list(APPEND RESGEN_SOURCE ${DUMMY_SRC})
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- include_directories(${GENERATION_ROOT})
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS} ${RESGEN_SOURCE})
- 
- target_link_libraries(${TARGET} PUBLIC imgui filament)
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
-diff --git a/libs/filamat/CMakeLists.txt b/libs/filamat/CMakeLists.txt
-index 2fc20d7e9..40dbf1935 100644
---- a/libs/filamat/CMakeLists.txt
-+++ b/libs/filamat/CMakeLists.txt
-@@ -77,12 +77,12 @@ set(SRCS
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- include_directories(${CMAKE_BINARY_DIR})
- 
- # Filamat
- add_library(${TARGET} STATIC ${HDRS} ${PRIVATE_HDRS} ${SRCS})
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- target_link_libraries(${TARGET} shaders filabridge utils smol-v)
- 
-diff --git a/libs/filamentapp/CMakeLists.txt b/libs/filamentapp/CMakeLists.txt
-index 2e0e95b7d..625d23248 100644
---- a/libs/filamentapp/CMakeLists.txt
-+++ b/libs/filamentapp/CMakeLists.txt
-@@ -136,13 +136,13 @@ set_target_properties(filamentapp-resources PROPERTIES FOLDER Samples/Resources)
- # Include and target definitions
- # ==================================================================================================
- 
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
- target_link_libraries(${TARGET} PUBLIC ${LIBS} filamentapp-resources)
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- target_include_directories(${TARGET} PRIVATE ${GENERATION_ROOT})
- 
-diff --git a/libs/filameshio/CMakeLists.txt b/libs/filameshio/CMakeLists.txt
-index 61847cd51..df1c7c6fa 100644
---- a/libs/filameshio/CMakeLists.txt
-+++ b/libs/filameshio/CMakeLists.txt
-@@ -18,9 +18,9 @@ set(SRCS src/MeshReader.cpp)
- # ==================================================================================================
- # Includes and target definition
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- target_link_libraries(${TARGET}
-     PRIVATE meshoptimizer
-diff --git a/libs/geometry/CMakeLists.txt b/libs/geometry/CMakeLists.txt
-index aa9b5b1db..9393748a3 100644
---- a/libs/geometry/CMakeLists.txt
-+++ b/libs/geometry/CMakeLists.txt
-@@ -23,7 +23,7 @@ set(SRCS
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
-@@ -35,7 +35,7 @@ set(GEOMETRY_DEPS
- target_link_libraries(${TARGET} PUBLIC math utils)
- target_link_libraries(${TARGET} PRIVATE ${GEOMETRY_DEPS})
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
-diff --git a/libs/gltfio/CMakeLists.txt b/libs/gltfio/CMakeLists.txt
-index 4d383dc8b..72ad8c9ab 100644
---- a/libs/gltfio/CMakeLists.txt
-+++ b/libs/gltfio/CMakeLists.txt
-@@ -171,19 +171,19 @@ set(DUMMY_SRC "${RESOURCE_DIR}/dummy.c")
- add_custom_command(OUTPUT ${DUMMY_SRC} COMMAND echo "//" > ${DUMMY_SRC})
- 
- add_library(uberarchive ${DUMMY_SRC} ${RESGEN_SOURCE})
--target_include_directories(uberarchive PUBLIC ${RESOURCE_DIR})
-+target_include_directories(uberarchive PUBLIC $<BUILD_INTERFACE:${RESOURCE_DIR}>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(uberarchive PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
- # Build the "core" library (no filamat)
- # ==================================================================================================
- 
--include_directories(${PUBLIC_HDR_DIR} ${RESOURCE_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}> $<BUILD_INTERFACE:${RESOURCE_DIR}>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- link_libraries(math utils filament cgltf stb ktxreader geometry tsl uberzlib)
- 
- add_library(gltfio_core STATIC ${PUBLIC_HDRS} ${SRCS})
- 
--target_include_directories(gltfio_core PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(gltfio_core PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(gltfio_core PROPERTIES FOLDER Libs)
- 
- target_compile_definitions(gltfio_core PUBLIC -DGLTFIO_DRACO_SUPPORTED=1)
-@@ -205,7 +205,7 @@ if (NOT WEBGL AND NOT ANDROID AND NOT IOS)
-     # ==================================================================================================
-     add_library(${TARGET} STATIC ${PUBLIC_HDRS} src/JitShaderProvider.cpp)
-     target_link_libraries(${TARGET} PUBLIC filamat gltfio_core)
--    target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+    target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
-     set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
-     if (NOT MSVC)
-         target_compile_options(${TARGET} PRIVATE -Wno-deprecated-register)
-diff --git a/libs/ibl/CMakeLists.txt b/libs/ibl/CMakeLists.txt
-index 7027e6e91..bdb36af4d 100644
---- a/libs/ibl/CMakeLists.txt
-+++ b/libs/ibl/CMakeLists.txt
-@@ -31,16 +31,16 @@ set(SRCS
- # ==================================================================================================
- # Target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} ${PUBLIC_HDRS} ${PRIVATE_HDRS} ${SRCS})
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- target_link_libraries(${TARGET} math utils)
- 
- add_library(${TARGET}-lite ${PUBLIC_HDRS} ${PRIVATE_HDRS} ${SRCS})
- target_compile_definitions(${TARGET}-lite PUBLIC -DFILAMENT_IBL_LITE=1)
--target_include_directories(${TARGET}-lite PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET}-lite PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET}-lite PROPERTIES FOLDER Libs)
- target_link_libraries(${TARGET}-lite math utils)
- 
-diff --git a/libs/iblprefilter/CMakeLists.txt b/libs/iblprefilter/CMakeLists.txt
-index 23de8317b..cfe2fa673 100644
---- a/libs/iblprefilter/CMakeLists.txt
-+++ b/libs/iblprefilter/CMakeLists.txt
-@@ -79,7 +79,7 @@ endif()
- # Includes & target definition
- # ==================================================================================================
- # specify where our headers are
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- include_directories(${GENERATION_ROOT})
- include_directories(src)
- 
-@@ -87,7 +87,7 @@ include_directories(src)
- add_library(${TARGET} STATIC ${PRIVATE_HDRS} ${PUBLIC_HDRS} ${SRCS})
- 
- # specify where the public headers of this library are
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
-diff --git a/libs/image/CMakeLists.txt b/libs/image/CMakeLists.txt
-index ffb26a094..cbda74d74 100644
---- a/libs/image/CMakeLists.txt
-+++ b/libs/image/CMakeLists.txt
-@@ -25,13 +25,13 @@ set(SRCS
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
- target_link_libraries(${TARGET} PUBLIC math utils)
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
-diff --git a/libs/imageio/CMakeLists.txt b/libs/imageio/CMakeLists.txt
-index 47544655b..d813ef462 100644
---- a/libs/imageio/CMakeLists.txt
-+++ b/libs/imageio/CMakeLists.txt
-@@ -8,11 +8,11 @@ set(PUBLIC_HDR_DIR include)
- # Sources and headers
- # ==================================================================================================
- set(PUBLIC_HDRS
--        include/imageio/BasisEncoder.h
--        include/imageio/HDRDecoder.h
--        include/imageio/ImageDecoder.h
--        include/imageio/ImageDiffer.h
--        include/imageio/ImageEncoder.h
-+        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/BasisEncoder.h
-+        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/HDRDecoder.h
-+        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/ImageDecoder.h
-+        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/ImageDiffer.h
-+        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/ImageEncoder.h
- )
- 
- set(SRCS
-@@ -26,11 +26,11 @@ set(SRCS
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- target_link_libraries(${TARGET} PUBLIC image math png tinyexr utils z basis_encoder)
-diff --git a/libs/ktxreader/CMakeLists.txt b/libs/ktxreader/CMakeLists.txt
-index 83a630ade..c3ecd3160 100644
---- a/libs/ktxreader/CMakeLists.txt
-+++ b/libs/ktxreader/CMakeLists.txt
-@@ -20,13 +20,13 @@ set(SRCS
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
- target_link_libraries(${TARGET} PUBLIC utils image filament basis_transcoder)
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
-diff --git a/libs/matdbg/CMakeLists.txt b/libs/matdbg/CMakeLists.txt
-index e58058548..05815da2e 100644
---- a/libs/matdbg/CMakeLists.txt
-+++ b/libs/matdbg/CMakeLists.txt
-@@ -68,7 +68,7 @@ set_target_properties(matdbg_resources PROPERTIES FOLDER Libs)
- # Include and target definitions
- # ==================================================================================================
- 
--include_directories(${PUBLIC_HDR_DIR} ${RESOURCE_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}> ${RESOURCE_DIR})
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
-@@ -88,7 +88,7 @@ target_link_libraries(${TARGET} PUBLIC
- 
- target_include_directories(${TARGET} PRIVATE ${filamat_SOURCE_DIR}/src)
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
-diff --git a/libs/math/CMakeLists.txt b/libs/math/CMakeLists.txt
-index 838aa2d53..52ad60c8d 100644
---- a/libs/math/CMakeLists.txt
-+++ b/libs/math/CMakeLists.txt
-@@ -37,11 +37,11 @@ set(SRCS src/dummy.cpp)
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- target_compile_options(${TARGET} PRIVATE ${OPTIMIZATION_FLAGS})
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
-diff --git a/libs/mathio/CMakeLists.txt b/libs/mathio/CMakeLists.txt
-index 4ad5126fc..d612e27d8 100644
---- a/libs/mathio/CMakeLists.txt
-+++ b/libs/mathio/CMakeLists.txt
-@@ -16,11 +16,11 @@ set(SRCS src/ostream.cpp)
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- target_compile_options(${TARGET} PRIVATE ${OPTIMIZATION_FLAGS})
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- target_link_libraries(${TARGET} PRIVATE math)
- 
-diff --git a/libs/uberz/CMakeLists.txt b/libs/uberz/CMakeLists.txt
-index e73e724d3..bee0ac639 100644
---- a/libs/uberz/CMakeLists.txt
-+++ b/libs/uberz/CMakeLists.txt
-@@ -21,13 +21,13 @@ set(SRCS
- # ==================================================================================================
- # Include and target definitions
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- 
- target_link_libraries(${TARGET} PUBLIC math utils filabridge zstd)
- 
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- # ==================================================================================================
-diff --git a/libs/utils/CMakeLists.txt b/libs/utils/CMakeLists.txt
-index d2f96fe6c..b3fec04af 100644
---- a/libs/utils/CMakeLists.txt
-+++ b/libs/utils/CMakeLists.txt
-@@ -100,10 +100,10 @@ endif()
- # ==================================================================================================
- # Includes and target definition
- # ==================================================================================================
--include_directories(${PUBLIC_HDR_DIR})
-+include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- 
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- target_link_libraries(${TARGET} PUBLIC tsl)
- 
-diff --git a/libs/viewer/CMakeLists.txt b/libs/viewer/CMakeLists.txt
-index cfc969988..c4b483339 100644
---- a/libs/viewer/CMakeLists.txt
-+++ b/libs/viewer/CMakeLists.txt
-@@ -31,7 +31,7 @@ set(SRCS
- # ==================================================================================================
- add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
- target_link_libraries(${TARGET} PUBLIC imgui filament gltfio_core filagui jsmn civetweb)
--target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
-+target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
- set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
- 
- if (FILAMENT_SAMPLES_STEREO_TYPE STREQUAL "instanced")
--- 
-2.44.0
-
diff --git a/pkgs/by-name/fi/filament/package.nix b/pkgs/by-name/fi/filament/package.nix
index dde6fa04352f..86f6a17fb66f 100644
--- a/pkgs/by-name/fi/filament/package.nix
+++ b/pkgs/by-name/fi/filament/package.nix
@@ -30,20 +30,14 @@ clangStdenv.mkDerivation rec {
     hash = "sha256-hKyyYSGvQnaS8vnYkm92PiSeMvjcIXza11ZvymhC+zk=";
   };
 
-  patches = [ ./0002-cmake-relocatable-target_include_directories.patch ];
-
+  # If you wish to un-vendor e.g. spirv-*, you could add extra find_package()s
+  # and ALIAS libs here, so as to match the phony targets declared in  third_party/:
   extraFindPackages = ''
     find_package(tsl-robin-map REQUIRED GLOBAL)
     add_library(tsl ALIAS tsl::robin_map)
 
     find_package(draco REQUIRED GLOBAL)
     add_library(dracodec ALIAS draco::draco_static)
-
-    # find_package(SPIRV-Tools REQUIRED GLOBAL)
-    # find_package(spirv_cross_core REQUIRED GLOBAL)
-    # find_package(spirv_cross_glsl REQUIRED GLOBAL)
-    # find_package(spirv_cross_msl REQUIRED GLOBAL)
-    # find_package(glslang REQUIRED GLOBAL)
   '';
 
   postPatch = ''
@@ -56,14 +50,19 @@ clangStdenv.mkDerivation rec {
     # out of the box with out buildInputs simply because the sonames match
     sed -i 's/^.*add_subdirectory.*EXTERNAL.*\(${
       lib.concatStringsSep "\\|" [
-        # "assimp"
-        # "stb"
         "draco"
-        # "meshoptimizer"
         "robin-map"
-        # They vendor an outdated imgui with different interfaces
+
+        # They vendor an outdated imgui with different interfaces,
+        # so we can't use ours:
         # "imgui"
+
         "libgtest"
+
+        # Failed to un-vendor for various reasons:
+        # "assimp"
+        # "stb"
+        # "meshoptimizer"
         # "spirv-tools"
         # "glslang"
         # "spirv-cross"
@@ -88,30 +87,8 @@ clangStdenv.mkDerivation rec {
 
     # Otherwise CMake fails to execute build/linux/combine-static-libs.sh
     patchShebangs .
-
-    while IFS= read -r -d $'\0' path ; do
-      sed -i "s/$installTargetsPattern/\1 EXPORT filament_target /" "$path"
-    done < <( find libs/ -iname CMakeLists.txt -print0 )
-
-    grep "install(TARGETS" $(find -iname CMakeLists.txt)
-
-    cat << \EOF >> CMakeLists.txt
-      include(CMakePackageConfigHelpers)
-      configure_package_config_file(filament-config.cmake.in filament-config.cmake INSTALL_DESTINATION ''${CMAKE_INSTALL_LIBDIR}/cmake/filament)
-      install(
-        EXPORT filament_target FILE filament-targets.cmake
-        DESTINATION ''${CMAKE_INSTALL_LIBDIR}/cmake/''${PROJECT_NAME})
-    EOF
-    cat << \EOF >> filament-config.cmake.in
-    include("''${CMAKE_CURRENT_LIST_DIR}/imgui-targets.cmake")
-    EOF
-
-    cat libs/filameshio/CMakeLists.txt
   '';
 
-  # installTargetsPattern = ''\(install(TARGETS[[:space:]]\+\([$][^$)[:space:]]\+\|[^)A-Z]\+\)\+[^)A-Z]*\)'';
-  installTargetsPattern = ''\(install(TARGETS[[:space:]]\+\([$][{]\?[^$)[:space:]]\+[}]\?[^[:space:])]*\|[^$}{)A-Z]\+\)[[:space:]]*\)'';
-
   nativeBuildInputs = [
     cmake
     python3Packages.python
@@ -120,15 +97,15 @@ clangStdenv.mkDerivation rec {
   ];
   buildInputs =
     [
-      spirv-headers
-      glslang
       # assimp
-      stb
       draco
+      glslang
       gtest
-      robin-map
-      meshoptimizer
       # imgui
+      meshoptimizer
+      robin-map
+      spirv-headers
+      stb
     ]
     ++ lib.optionals clangStdenv.hostPlatform.isLinux [
       libGL
diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index c4434fad063f..771e0ebae9c7 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenv,
   fetchzip,
 }:
@@ -11,4 +12,14 @@ stdenv.mkDerivation {
     ];
     hash = "sha256-m5MZfYAT9AtAXh2zk3lZasTfTGVbY8KWnyeftMaLanQ=";
   };
+  meta = {
+    description = "A small data compression library";
+    homepage = "http://software.schmorp.de/pkg/liblzf.html";
+    license = lib.licenses.bsd2 // {
+      # Alternatively available under gpl2
+      url = "http://cvs.schmorp.de/liblzf/LICENSE?revision=1.7&view=markup";
+    };
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+    platforms = lib.platforms.all;
+  };
 }
diff --git a/pkgs/by-name/op/open3d/0001-cmake-correct-msgpack-package-name.patch b/pkgs/by-name/op/open3d/0001-cmake-correct-msgpack-package-name.patch
new file mode 100644
index 000000000000..a89bf63c63dd
--- /dev/null
+++ b/pkgs/by-name/op/open3d/0001-cmake-correct-msgpack-package-name.patch
@@ -0,0 +1,25 @@
+From f5afa1c4c47db3ea3b24f9eb33a4efceafa10e3e Mon Sep 17 00:00:00 2001
+From: Someone Serge <sergei.kozlukov@aalto.fi>
+Date: Mon, 17 Jun 2024 02:54:29 +0000
+Subject: [PATCH] cmake: correct msgpack package name
+
+---
+ 3rdparty/find_dependencies.cmake | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/3rdparty/find_dependencies.cmake b/3rdparty/find_dependencies.cmake
+index 45555b83a..40266805d 100644
+--- a/3rdparty/find_dependencies.cmake
++++ b/3rdparty/find_dependencies.cmake
+@@ -1446,7 +1446,7 @@ endif()
+ # msgpack
+ if(USE_SYSTEM_MSGPACK)
+     open3d_find_package_3rdparty_library(3rdparty_msgpack
+-        PACKAGE msgpack-cxx
++        PACKAGE msgpack
+         TARGETS msgpack-cxx
+     )
+     if(NOT 3rdparty_msgpack_FOUND)
+-- 
+2.44.0
+
diff --git a/pkgs/by-name/op/open3d/Findfilament.cmake b/pkgs/by-name/op/open3d/Findfilament.cmake
new file mode 100644
index 000000000000..eb1e98cd4ff6
--- /dev/null
+++ b/pkgs/by-name/op/open3d/Findfilament.cmake
@@ -0,0 +1,66 @@
+cmake_policy(PUSH)
+
+find_library(
+  FILAMENT_LIBRARY
+  NAMES filament
+  HINTS ${filament_DIR}
+  PATH_SUFFIXES lib lib/x86_64)
+
+find_library(
+  FILAMENT_GEOMETRY_LIBRARY
+  NAMES geometry
+  HINTS ${filament_DIR}
+  PATH_SUFFIXES lib lib/x86_64)
+
+find_library(
+  FILAMENT_IMAGE_LIBRARY
+  NAMES image
+  HINTS ${filament_DIR}
+  PATH_SUFFIXES lib lib/x86_64)
+
+find_path(
+  FILAMENT_INCLUDE_DIR FilamentAPI.h
+  HINTS ${filament_DIR}
+  PATH_SUFFIXES include/filament)
+find_path(
+  FILAMENT_GEOMETRY_INCLUDE_DIR TangentSpaceMesh.h
+  HINTS ${filament_DIR}
+  PATH_SUFFIXES include/geometry)
+find_path(
+  FILAMENT_IMAGE_INCLUDE_DIR Ktx1Bundle.h
+  HINTS ${filament_DIR}
+  PATH_SUFFIXES include/image)
+
+find_program(
+  FILAMENT_MATC
+  NAMES matc
+  HINTS ${filament_DIR})
+
+include(FindPackageHandleStandardArgs)
+find_package_handle_standard_args(
+  filament
+  REQUIRED_VARS FILAMENT_LIBRARY FILAMENT_GEOMETRY_LIBRARY
+                FILAMENT_IMAGE_LIBRARY FILAMENT_MATC FILAMENT_INCLUDE_DIR)
+if(filament_FOUND)
+  if(NOT TARGET filament::filament)
+    add_library(filament::filament INTERFACE IMPORTED)
+    target_link_libraries(filament::filament INTERFACE "${FILAMENT_LIBRARY}")
+    target_include_directories(filament::filament SYSTEM
+                               INTERFACE "${FILAMENT_INCLUDE_DIR}")
+  endif()
+  if(NOT TARGET filament::geometry)
+    add_library(filament::geometry INTERFACE IMPORTED)
+    target_link_libraries(filament::geometry
+                          INTERFACE "${FILAMENT_GEOMETRY_LIBRARY}")
+    target_include_directories(filament::geometry SYSTEM
+                               INTERFACE "${FILAMENT_GEOMETRY_INCLUDE_DIR}")
+  endif()
+  if(NOT TARGET filament::image)
+    add_library(filament::image INTERFACE IMPORTED)
+    target_link_libraries(filament::image INTERFACE "${FILAMENT_IMAGE_LIBRARY}")
+    target_include_directories(filament::image SYSTEM
+                               INTERFACE "${FILAMENT_IMAGE_INCLUDE_DIR}")
+  endif()
+endif()
+
+cmake_policy(POP)
diff --git a/pkgs/by-name/op/open3d/Findliblzf.cmake b/pkgs/by-name/op/open3d/Findliblzf.cmake
new file mode 100644
index 000000000000..b2e43a8c1204
--- /dev/null
+++ b/pkgs/by-name/op/open3d/Findliblzf.cmake
@@ -0,0 +1,18 @@
+cmake_policy(PUSH)
+find_library(
+  LIBLZF_LIBRARY
+  NAMES lzf
+  PATH_SUFFIXES lib)
+find_path(LIBLZF_INCLUDE_DIR lzf.h PATH_SUFFIXES include)
+include(FindPackageHandleStandardArgs)
+find_package_handle_standard_args(liblzf REQUIRED_VARS LIBLZF_LIBRARY
+                                                       LIBLZF_INCLUDE_DIR)
+if(liblzf_FOUND)
+  if(NOT TARGET liblzf::liblzf)
+    add_library(liblzf::liblzf INTERFACE IMPORTED)
+    target_link_libraries(liblzf::liblzf INTERFACE "${LIBLZF_LIBRARY}")
+    target_include_directories(liblzf::liblzf SYSTEM
+                               INTERFACE "${LIBLZF_INCLUDE_DIR}")
+  endif()
+endif()
+cmake_policy(POP)
diff --git a/pkgs/by-name/op/open3d/package.nix b/pkgs/by-name/op/open3d/package.nix
index 29ca145fc762..6aa548b6775d 100644
--- a/pkgs/by-name/op/open3d/package.nix
+++ b/pkgs/by-name/op/open3d/package.nix
@@ -25,6 +25,7 @@
   libz,
   liblzf,
   msgpack,
+  fmt,
   nanoflann,
   boringssl,
   qhull,
@@ -52,6 +53,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-VMykWYfWUzhG+Db1I/9D1GTKd3OzmSXvwzXwaZnu8uI=";
   };
 
+  patches = [ ./0001-cmake-correct-msgpack-package-name.patch ];
+
   postPatch = ''
     substituteInPlace "cmake/Open3DFetchISPCCompiler.cmake" \
       --replace-fail \
@@ -64,8 +67,16 @@ stdenv.mkDerivation rec {
     find_package(jsoncpp REQUIRED)
     add_library(jsoncpp ALIAS jsoncpp_lib)
     EOF
+
+    rm -rf build/filament
+    mkdir -p cmake/
+    cp ${./Findfilament.cmake} ./cmake/Findfilament.cmake
+    cp ${./Findliblzf.cmake} ./cmake/Findliblzf.cmake
+    addToSearchPath CMAKE_MODULE_PATH $PWD/cmake
   '';
 
+  cmakeBuildDir = "builddir"; # build/ is checked in git
+
   nativeBuildInputs = [
     cmake
     ispc
@@ -73,35 +84,36 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    jsoncpp
     assimp
     blas
+    boringssl
     curl
+    draco.tinygltf
     eigen
     embree
+    filament
+    fmt
     glew
     glfw3
     imgui
+    jsoncpp
     libjpeg
     libjpeg_turbo
+    liblzf
     libpng
+    libz
     msgpack
     nanoflann
-    boringssl
     qhull
     tbb
-    draco # tinygltf
     vtk
     vulkan-headers
     vulkan-loader
     xorg.libX11
-    xorg.libXrandr
-    xorg.libXinerama
     xorg.libXcursor
+    xorg.libXinerama
+    xorg.libXrandr
     zeromq
-    libz
-    liblzf
-    filament
   ] ++ lib.optionals cudaSupport [ stdgpu ];
 
   preConfigure = ''
@@ -120,7 +132,7 @@ stdenv.mkDerivation rec {
     (lib.cmakeFeature "BORINGSSL_ROOT_DIR" "${lib.getDev boringssl}")
 
     # Doesn't seem to generate a `*Config.cmake` file
-    (lib.cmakeFeature "filament_DIR" "${lib.getDev filament}")
+    (lib.cmakeFeature "filament_DIR" "${lib.getDev filament}/share/cmake")
   ];
 
   meta = {
diff --git a/pkgs/by-name/uv/uvatlas/package.nix b/pkgs/by-name/uv/uvatlas/package.nix
new file mode 100644
index 000000000000..db845a88eac0
--- /dev/null
+++ b/pkgs/by-name/uv/uvatlas/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  directxmath,
+  directx-headers,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "uvatlas";
+  version = "2024.06";
+
+  src = fetchFromGitHub {
+    owner = "Microsoft";
+    repo = "UVAtlas";
+    rev = "jun2024";
+    hash = "sha256-2rnhs/1yUd187+W8A3GoHZ5z7W5lxo7Y35rCg5Vgflc=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    directxmath
+    directx-headers
+  ];
+
+  meta = {
+    description = "UVAtlas isochart texture atlas";
+    homepage = "https://github.com/Microsoft/UVAtlas";
+    changelog = "https://github.com/Microsoft/UVAtlas/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+    mainProgram = "uvatlas";
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/directx-headers/default.nix b/pkgs/development/libraries/directx-headers/default.nix
index 061d18d15016..5737ef17fa6b 100644
--- a/pkgs/development/libraries/directx-headers/default.nix
+++ b/pkgs/development/libraries/directx-headers/default.nix
@@ -1,4 +1,13 @@
-{ lib, stdenv, fetchFromGitHub, meson, ninja }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  meson,
+  ninja,
+  pkg-config,
+}:
+
 stdenv.mkDerivation rec {
   pname = "directx-headers";
   version = "1.614.0";
@@ -10,16 +19,70 @@ stdenv.mkDerivation rec {
     hash = "sha256-0LaN9D3cKVacMJhZCe9oxDPHpd1jdCAV0ImG2rSgnxc=";
   };
 
-  nativeBuildInputs = [ meson ninja ];
+  # Build using meson but do generate a directx-headers-config.cmake
+  postPatch = ''
+    cat << \EOF > directx-headers.cmake.in
+    @PACKAGE_INIT@
+
+    find_library(DX_HEADERS_LIBRARY
+      NAMES d3dx12-format-properties
+      HINTS "@PACKAGE_CMAKE_INSTALL_LIBDIR@")
+    find_library(DX_GUIDS_LIBRARY
+      NAMES DirectX-Guids
+      HINTS "@PACKAGE_CMAKE_INSTALL_LIBDIR@")
+
+    include(FindPackageHandleStandardArgs)
+    find_package_handle_standard_args(directx-headers REQUIRED_VARS DX_HEADERS_LIBRARY DX_GUIDS_LIBRARY)
+
+    if (directx-headers_FOUND)
+      if (NOT TARGET Microsoft::DirectX-Headers)
+        add_library(Microsoft::DirectX-Headers INTERFACE IMPORTED)
+        target_link_libraries(Microsoft::DirectX-Headers INTERFACE "''${DX_HEADERS_LIBRARY}")
+        target_include_directories(Microsoft::DirectX-Headers INTERFACE "@DIRECTX_HEADERS_INCLUDE_DIRS@")
+      endif()
+      if (NOT TARGET Microsoft::DirectX-Guids)
+        add_library(Microsoft::DirectX-Guids INTERFACE IMPORTED)
+        target_link_libraries(Microsoft::DirectX-Guids INTERFACE "''${DX_GUIDS_LIBRARY}")
+        target_include_directories(Microsoft::DirectX-Guids INTERFACE "@DIRECTX_HEADERS_INCLUDE_DIRS@")
+      endif()
+    endif()
+    EOF
+
+    cat << \EOF >> meson.build
+    cmake = import('cmake')
+    cmake.write_basic_package_version_file(name: 'directx-headers', version: meson.project_version())
+    conf = configuration_data()
+    install_inc_dirs = []
+    foreach d : install_inc_subdirs
+      install_inc_dirs += [join_paths(get_option('prefix'), get_option('includedir'), d)]
+    endforeach
+    conf.set('DIRECTX_HEADERS_INCLUDE_DIRS', ';'.join(install_inc_dirs))
+    conf.set('PACKAGE_CMAKE_INSTALL_LIBDIR', join_paths(get_option('prefix'), get_option('libdir')))
+    cmake.configure_package_config_file(
+        name: 'directx-headers',
+        input: 'directx-headers.cmake.in',
+        configuration: conf
+    )
+    EOF
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    meson
+    ninja
+    pkg-config
+  ];
+
+  dontUseCmakeConfigure = true;
 
   # tests require WSL2
-  mesonFlags = [ "-Dbuild-test=false" ];
+  mesonFlags = [ (lib.mesonBool "build-test" false) ];
 
-  meta = with lib; {
+  meta = {
     description = "Official D3D12 headers from Microsoft";
     homepage = "https://github.com/microsoft/DirectX-Headers";
-    license = licenses.mit;
-    maintainers = with maintainers; [ k900 ];
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ k900 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/draco/default.nix b/pkgs/development/libraries/draco/default.nix
index 677c7e636986..20fa30e9cb08 100644
--- a/pkgs/development/libraries/draco/default.nix
+++ b/pkgs/development/libraries/draco/default.nix
@@ -54,7 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-include cstdint"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit tinygltf;
+    updateScript = nix-update-script { };
+  };
 
   meta = with lib; {
     description = "Library for compressing and decompressing 3D geometric meshes and point clouds";
