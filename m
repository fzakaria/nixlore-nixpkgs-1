From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nerfstudio: init at 1.1.2
Date: Mon, 17 Jun 2024 19:20:29 +0000
Message-ID: <320599.patch.6909fb9a9443@nixpkgs.nixlore.dev>
In-Reply-To: <320599@nixpkgs.nixlore.dev>
References: <320599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320599/commits/6909fb9a94431facc1188b374b04b33cf679d79c
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...locatable-target_include_directories.patch | 490 ++++++++++++++++++
 pkgs/by-name/fi/filament/package.nix          | 157 ++++++
 pkgs/by-name/li/liblzf/package.nix            |  14 +
 pkgs/by-name/op/open3d/package.nix            | 135 +++++
 pkgs/by-name/st/stdgpu/package.nix            |  30 ++
 .../libraries/boringssl/default.nix           |  24 +-
 .../python-modules/fpsample/default.nix       |  48 ++
 .../python-modules/gsplat/default.nix         |  39 ++
 .../python-modules/nerfacc/default.nix        |  66 +++
 .../python-modules/nerfstudio/default.nix     | 203 ++++++++
 .../python-modules/newrawpy/default.nix       |  39 ++
 .../nuscenes-devkit/default.nix               |  68 +++
 pkgs/tools/graphics/spirv-cross/default.nix   |   8 +
 pkgs/top-level/python-packages.nix            |  12 +
 14 files changed, 1325 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/fi/filament/0002-cmake-relocatable-target_include_directories.patch
 create mode 100644 pkgs/by-name/fi/filament/package.nix
 create mode 100644 pkgs/by-name/li/liblzf/package.nix
 create mode 100644 pkgs/by-name/op/open3d/package.nix
 create mode 100644 pkgs/by-name/st/stdgpu/package.nix
 create mode 100644 pkgs/development/python-modules/fpsample/default.nix
 create mode 100644 pkgs/development/python-modules/gsplat/default.nix
 create mode 100644 pkgs/development/python-modules/nerfacc/default.nix
 create mode 100644 pkgs/development/python-modules/nerfstudio/default.nix
 create mode 100644 pkgs/development/python-modules/newrawpy/default.nix
 create mode 100644 pkgs/development/python-modules/nuscenes-devkit/default.nix

diff --git a/pkgs/by-name/fi/filament/0002-cmake-relocatable-target_include_directories.patch b/pkgs/by-name/fi/filament/0002-cmake-relocatable-target_include_directories.patch
new file mode 100644
index 000000000000..8e2bd47e5cfb
--- /dev/null
+++ b/pkgs/by-name/fi/filament/0002-cmake-relocatable-target_include_directories.patch
@@ -0,0 +1,490 @@
+From 9846c94c84c9986855e785833a4d5f8803abd043 Mon Sep 17 00:00:00 2001
+From: Someone Serge <sergei.kozlukov@aalto.fi>
+Date: Sat, 15 Jun 2024 23:33:27 +0000
+Subject: [PATCH 2/2] cmake: relocatable target_include_directories()
+
+---
+ libs/bluegl/CMakeLists.txt       |  4 ++--
+ libs/bluevk/CMakeLists.txt       |  4 ++--
+ libs/camutils/CMakeLists.txt     |  4 ++--
+ libs/filabridge/CMakeLists.txt   |  4 ++--
+ libs/filaflat/CMakeLists.txt     |  4 ++--
+ libs/filagui/CMakeLists.txt      |  4 ++--
+ libs/filamat/CMakeLists.txt      |  4 ++--
+ libs/filamentapp/CMakeLists.txt  |  4 ++--
+ libs/filameshio/CMakeLists.txt   |  4 ++--
+ libs/geometry/CMakeLists.txt     |  4 ++--
+ libs/gltfio/CMakeLists.txt       |  8 ++++----
+ libs/ibl/CMakeLists.txt          |  6 +++---
+ libs/iblprefilter/CMakeLists.txt |  4 ++--
+ libs/image/CMakeLists.txt        |  4 ++--
+ libs/imageio/CMakeLists.txt      | 14 +++++++-------
+ libs/ktxreader/CMakeLists.txt    |  4 ++--
+ libs/matdbg/CMakeLists.txt       |  4 ++--
+ libs/math/CMakeLists.txt         |  4 ++--
+ libs/mathio/CMakeLists.txt       |  4 ++--
+ libs/uberz/CMakeLists.txt        |  4 ++--
+ libs/utils/CMakeLists.txt        |  4 ++--
+ libs/viewer/CMakeLists.txt       |  2 +-
+ 22 files changed, 51 insertions(+), 51 deletions(-)
+
+diff --git a/libs/bluegl/CMakeLists.txt b/libs/bluegl/CMakeLists.txt
+index 02a3676c9..0e9880b72 100644
+--- a/libs/bluegl/CMakeLists.txt
++++ b/libs/bluegl/CMakeLists.txt
+@@ -45,13 +45,13 @@ else()
+ endif()
+ 
+ # specify where our headers are
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ # we're building a library
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+ # specify where the public headers of this library are
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ if (WIN32)
+diff --git a/libs/bluevk/CMakeLists.txt b/libs/bluevk/CMakeLists.txt
+index bc5986e64..2eb626612 100644
+--- a/libs/bluevk/CMakeLists.txt
++++ b/libs/bluevk/CMakeLists.txt
+@@ -19,13 +19,13 @@ else()
+     message(FATAL_ERROR "Platform not supported. BlueVK supports Linux, Android, MacOS X, and Windows.")
+ endif()
+ 
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+ target_link_libraries(${TARGET} utils math)
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # test_bluevk is not supported on mobile or Windows
+diff --git a/libs/camutils/CMakeLists.txt b/libs/camutils/CMakeLists.txt
+index 97ed05f74..7097a4c87 100644
+--- a/libs/camutils/CMakeLists.txt
++++ b/libs/camutils/CMakeLists.txt
+@@ -24,13 +24,13 @@ set(SRCS
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+ target_link_libraries(${TARGET} PUBLIC math)
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+diff --git a/libs/filabridge/CMakeLists.txt b/libs/filabridge/CMakeLists.txt
+index 515103320..06e5f961e 100644
+--- a/libs/filabridge/CMakeLists.txt
++++ b/libs/filabridge/CMakeLists.txt
+@@ -18,10 +18,10 @@ set(SRCS
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ target_link_libraries(${TARGET} utils)
+diff --git a/libs/filaflat/CMakeLists.txt b/libs/filaflat/CMakeLists.txt
+index 378c31c8a..d6b586403 100644
+--- a/libs/filaflat/CMakeLists.txt
++++ b/libs/filaflat/CMakeLists.txt
+@@ -18,10 +18,10 @@ set(SRCS
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} ${HDRS} ${SRCS})
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ target_link_libraries(${TARGET} filabridge utils)
+diff --git a/libs/filagui/CMakeLists.txt b/libs/filagui/CMakeLists.txt
+index 55f3d867f..395f287ac 100644
+--- a/libs/filagui/CMakeLists.txt
++++ b/libs/filagui/CMakeLists.txt
+@@ -81,14 +81,14 @@ list(APPEND RESGEN_SOURCE ${DUMMY_SRC})
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ include_directories(${GENERATION_ROOT})
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS} ${RESGEN_SOURCE})
+ 
+ target_link_libraries(${TARGET} PUBLIC imgui filament)
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+diff --git a/libs/filamat/CMakeLists.txt b/libs/filamat/CMakeLists.txt
+index 2fc20d7e9..40dbf1935 100644
+--- a/libs/filamat/CMakeLists.txt
++++ b/libs/filamat/CMakeLists.txt
+@@ -77,12 +77,12 @@ set(SRCS
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ include_directories(${CMAKE_BINARY_DIR})
+ 
+ # Filamat
+ add_library(${TARGET} STATIC ${HDRS} ${PRIVATE_HDRS} ${SRCS})
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ target_link_libraries(${TARGET} shaders filabridge utils smol-v)
+ 
+diff --git a/libs/filamentapp/CMakeLists.txt b/libs/filamentapp/CMakeLists.txt
+index 2e0e95b7d..625d23248 100644
+--- a/libs/filamentapp/CMakeLists.txt
++++ b/libs/filamentapp/CMakeLists.txt
+@@ -136,13 +136,13 @@ set_target_properties(filamentapp-resources PROPERTIES FOLDER Samples/Resources)
+ # Include and target definitions
+ # ==================================================================================================
+ 
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+ target_link_libraries(${TARGET} PUBLIC ${LIBS} filamentapp-resources)
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ target_include_directories(${TARGET} PRIVATE ${GENERATION_ROOT})
+ 
+diff --git a/libs/filameshio/CMakeLists.txt b/libs/filameshio/CMakeLists.txt
+index 61847cd51..df1c7c6fa 100644
+--- a/libs/filameshio/CMakeLists.txt
++++ b/libs/filameshio/CMakeLists.txt
+@@ -18,9 +18,9 @@ set(SRCS src/MeshReader.cpp)
+ # ==================================================================================================
+ # Includes and target definition
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ target_link_libraries(${TARGET}
+     PRIVATE meshoptimizer
+diff --git a/libs/geometry/CMakeLists.txt b/libs/geometry/CMakeLists.txt
+index aa9b5b1db..9393748a3 100644
+--- a/libs/geometry/CMakeLists.txt
++++ b/libs/geometry/CMakeLists.txt
+@@ -23,7 +23,7 @@ set(SRCS
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+@@ -35,7 +35,7 @@ set(GEOMETRY_DEPS
+ target_link_libraries(${TARGET} PUBLIC math utils)
+ target_link_libraries(${TARGET} PRIVATE ${GEOMETRY_DEPS})
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+diff --git a/libs/gltfio/CMakeLists.txt b/libs/gltfio/CMakeLists.txt
+index 4d383dc8b..72ad8c9ab 100644
+--- a/libs/gltfio/CMakeLists.txt
++++ b/libs/gltfio/CMakeLists.txt
+@@ -171,19 +171,19 @@ set(DUMMY_SRC "${RESOURCE_DIR}/dummy.c")
+ add_custom_command(OUTPUT ${DUMMY_SRC} COMMAND echo "//" > ${DUMMY_SRC})
+ 
+ add_library(uberarchive ${DUMMY_SRC} ${RESGEN_SOURCE})
+-target_include_directories(uberarchive PUBLIC ${RESOURCE_DIR})
++target_include_directories(uberarchive PUBLIC $<BUILD_INTERFACE:${RESOURCE_DIR}>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(uberarchive PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+ # Build the "core" library (no filamat)
+ # ==================================================================================================
+ 
+-include_directories(${PUBLIC_HDR_DIR} ${RESOURCE_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}> $<BUILD_INTERFACE:${RESOURCE_DIR}>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ link_libraries(math utils filament cgltf stb ktxreader geometry tsl uberzlib)
+ 
+ add_library(gltfio_core STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+-target_include_directories(gltfio_core PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(gltfio_core PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(gltfio_core PROPERTIES FOLDER Libs)
+ 
+ target_compile_definitions(gltfio_core PUBLIC -DGLTFIO_DRACO_SUPPORTED=1)
+@@ -205,7 +205,7 @@ if (NOT WEBGL AND NOT ANDROID AND NOT IOS)
+     # ==================================================================================================
+     add_library(${TARGET} STATIC ${PUBLIC_HDRS} src/JitShaderProvider.cpp)
+     target_link_libraries(${TARGET} PUBLIC filamat gltfio_core)
+-    target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++    target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+     set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+     if (NOT MSVC)
+         target_compile_options(${TARGET} PRIVATE -Wno-deprecated-register)
+diff --git a/libs/ibl/CMakeLists.txt b/libs/ibl/CMakeLists.txt
+index 7027e6e91..bdb36af4d 100644
+--- a/libs/ibl/CMakeLists.txt
++++ b/libs/ibl/CMakeLists.txt
+@@ -31,16 +31,16 @@ set(SRCS
+ # ==================================================================================================
+ # Target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} ${PUBLIC_HDRS} ${PRIVATE_HDRS} ${SRCS})
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ target_link_libraries(${TARGET} math utils)
+ 
+ add_library(${TARGET}-lite ${PUBLIC_HDRS} ${PRIVATE_HDRS} ${SRCS})
+ target_compile_definitions(${TARGET}-lite PUBLIC -DFILAMENT_IBL_LITE=1)
+-target_include_directories(${TARGET}-lite PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET}-lite PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET}-lite PROPERTIES FOLDER Libs)
+ target_link_libraries(${TARGET}-lite math utils)
+ 
+diff --git a/libs/iblprefilter/CMakeLists.txt b/libs/iblprefilter/CMakeLists.txt
+index 23de8317b..cfe2fa673 100644
+--- a/libs/iblprefilter/CMakeLists.txt
++++ b/libs/iblprefilter/CMakeLists.txt
+@@ -79,7 +79,7 @@ endif()
+ # Includes & target definition
+ # ==================================================================================================
+ # specify where our headers are
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ include_directories(${GENERATION_ROOT})
+ include_directories(src)
+ 
+@@ -87,7 +87,7 @@ include_directories(src)
+ add_library(${TARGET} STATIC ${PRIVATE_HDRS} ${PUBLIC_HDRS} ${SRCS})
+ 
+ # specify where the public headers of this library are
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+diff --git a/libs/image/CMakeLists.txt b/libs/image/CMakeLists.txt
+index ffb26a094..cbda74d74 100644
+--- a/libs/image/CMakeLists.txt
++++ b/libs/image/CMakeLists.txt
+@@ -25,13 +25,13 @@ set(SRCS
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+ target_link_libraries(${TARGET} PUBLIC math utils)
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+diff --git a/libs/imageio/CMakeLists.txt b/libs/imageio/CMakeLists.txt
+index 47544655b..d813ef462 100644
+--- a/libs/imageio/CMakeLists.txt
++++ b/libs/imageio/CMakeLists.txt
+@@ -8,11 +8,11 @@ set(PUBLIC_HDR_DIR include)
+ # Sources and headers
+ # ==================================================================================================
+ set(PUBLIC_HDRS
+-        include/imageio/BasisEncoder.h
+-        include/imageio/HDRDecoder.h
+-        include/imageio/ImageDecoder.h
+-        include/imageio/ImageDiffer.h
+-        include/imageio/ImageEncoder.h
++        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/BasisEncoder.h
++        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/HDRDecoder.h
++        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/ImageDecoder.h
++        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/ImageDiffer.h
++        $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>/imageio/ImageEncoder.h
+ )
+ 
+ set(SRCS
+@@ -26,11 +26,11 @@ set(SRCS
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ target_link_libraries(${TARGET} PUBLIC image math png tinyexr utils z basis_encoder)
+diff --git a/libs/ktxreader/CMakeLists.txt b/libs/ktxreader/CMakeLists.txt
+index 83a630ade..c3ecd3160 100644
+--- a/libs/ktxreader/CMakeLists.txt
++++ b/libs/ktxreader/CMakeLists.txt
+@@ -20,13 +20,13 @@ set(SRCS
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+ target_link_libraries(${TARGET} PUBLIC utils image filament basis_transcoder)
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+diff --git a/libs/matdbg/CMakeLists.txt b/libs/matdbg/CMakeLists.txt
+index e58058548..05815da2e 100644
+--- a/libs/matdbg/CMakeLists.txt
++++ b/libs/matdbg/CMakeLists.txt
+@@ -68,7 +68,7 @@ set_target_properties(matdbg_resources PROPERTIES FOLDER Libs)
+ # Include and target definitions
+ # ==================================================================================================
+ 
+-include_directories(${PUBLIC_HDR_DIR} ${RESOURCE_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}> ${RESOURCE_DIR})
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+@@ -88,7 +88,7 @@ target_link_libraries(${TARGET} PUBLIC
+ 
+ target_include_directories(${TARGET} PRIVATE ${filamat_SOURCE_DIR}/src)
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+diff --git a/libs/math/CMakeLists.txt b/libs/math/CMakeLists.txt
+index 838aa2d53..52ad60c8d 100644
+--- a/libs/math/CMakeLists.txt
++++ b/libs/math/CMakeLists.txt
+@@ -37,11 +37,11 @@ set(SRCS src/dummy.cpp)
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ target_compile_options(${TARGET} PRIVATE ${OPTIMIZATION_FLAGS})
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+diff --git a/libs/mathio/CMakeLists.txt b/libs/mathio/CMakeLists.txt
+index 4ad5126fc..d612e27d8 100644
+--- a/libs/mathio/CMakeLists.txt
++++ b/libs/mathio/CMakeLists.txt
+@@ -16,11 +16,11 @@ set(SRCS src/ostream.cpp)
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ target_compile_options(${TARGET} PRIVATE ${OPTIMIZATION_FLAGS})
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ target_link_libraries(${TARGET} PRIVATE math)
+ 
+diff --git a/libs/uberz/CMakeLists.txt b/libs/uberz/CMakeLists.txt
+index e73e724d3..bee0ac639 100644
+--- a/libs/uberz/CMakeLists.txt
++++ b/libs/uberz/CMakeLists.txt
+@@ -21,13 +21,13 @@ set(SRCS
+ # ==================================================================================================
+ # Include and target definitions
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ 
+ target_link_libraries(${TARGET} PUBLIC math utils filabridge zstd)
+ 
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ # ==================================================================================================
+diff --git a/libs/utils/CMakeLists.txt b/libs/utils/CMakeLists.txt
+index d2f96fe6c..b3fec04af 100644
+--- a/libs/utils/CMakeLists.txt
++++ b/libs/utils/CMakeLists.txt
+@@ -100,10 +100,10 @@ endif()
+ # ==================================================================================================
+ # Includes and target definition
+ # ==================================================================================================
+-include_directories(${PUBLIC_HDR_DIR})
++include_directories($<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ 
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ target_link_libraries(${TARGET} PUBLIC tsl)
+ 
+diff --git a/libs/viewer/CMakeLists.txt b/libs/viewer/CMakeLists.txt
+index cfc969988..c4b483339 100644
+--- a/libs/viewer/CMakeLists.txt
++++ b/libs/viewer/CMakeLists.txt
+@@ -31,7 +31,7 @@ set(SRCS
+ # ==================================================================================================
+ add_library(${TARGET} STATIC ${PUBLIC_HDRS} ${SRCS})
+ target_link_libraries(${TARGET} PUBLIC imgui filament gltfio_core filagui jsmn civetweb)
+-target_include_directories(${TARGET} PUBLIC ${PUBLIC_HDR_DIR})
++target_include_directories(${TARGET} PUBLIC $<BUILD_INTERFACE:include>$<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)
+ set_target_properties(${TARGET} PROPERTIES FOLDER Libs)
+ 
+ if (FILAMENT_SAMPLES_STEREO_TYPE STREQUAL "instanced")
+-- 
+2.44.0
+
diff --git a/pkgs/by-name/fi/filament/package.nix b/pkgs/by-name/fi/filament/package.nix
new file mode 100644
index 000000000000..dde6fa04352f
--- /dev/null
+++ b/pkgs/by-name/fi/filament/package.nix
@@ -0,0 +1,157 @@
+{
+  lib,
+  clangStdenv,
+  fetchFromGitHub,
+  cmake,
+  assimp,
+  libGL,
+  python3Packages,
+  spirv-tools,
+  spirv-cross,
+  spirv-headers,
+  glslang,
+  draco,
+  gtest,
+  robin-map,
+  meshoptimizer,
+  xorg,
+  imgui,
+  stb,
+}:
+
+clangStdenv.mkDerivation rec {
+  pname = "filament";
+  version = "1.52.3";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "filament";
+    rev = "v${version}";
+    hash = "sha256-hKyyYSGvQnaS8vnYkm92PiSeMvjcIXza11ZvymhC+zk=";
+  };
+
+  patches = [ ./0002-cmake-relocatable-target_include_directories.patch ];
+
+  extraFindPackages = ''
+    find_package(tsl-robin-map REQUIRED GLOBAL)
+    add_library(tsl ALIAS tsl::robin_map)
+
+    find_package(draco REQUIRED GLOBAL)
+    add_library(dracodec ALIAS draco::draco_static)
+
+    # find_package(SPIRV-Tools REQUIRED GLOBAL)
+    # find_package(spirv_cross_core REQUIRED GLOBAL)
+    # find_package(spirv_cross_glsl REQUIRED GLOBAL)
+    # find_package(spirv_cross_msl REQUIRED GLOBAL)
+    # find_package(glslang REQUIRED GLOBAL)
+  '';
+
+  postPatch = ''
+    # Hard-codes libc++ for no reason, then fails with a warning-error about
+    # the unused -stdlib argument
+    sed -i 's/^.*libc++.*$//' CMakeLists.txt
+
+    # Upstream vendors everything in the good world,
+    # but most of the time their target_link_libraries() works
+    # out of the box with out buildInputs simply because the sonames match
+    sed -i 's/^.*add_subdirectory.*EXTERNAL.*\(${
+      lib.concatStringsSep "\\|" [
+        # "assimp"
+        # "stb"
+        "draco"
+        # "meshoptimizer"
+        "robin-map"
+        # They vendor an outdated imgui with different interfaces
+        # "imgui"
+        "libgtest"
+        # "spirv-tools"
+        # "glslang"
+        # "spirv-cross"
+      ]
+    }\).*$//' CMakeLists.txt
+
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "# Sub-projects" "# Sub-projects
+      $extraFindPackages"
+
+    # Uses the otherwise undeclared uint32_t:
+    sed -i "1i#include <cstdint>" tools/glslminifier/src/GlslMinify.h
+
+    # An undeclared snprintf
+    sed -i "1i#include <stdio.h>" third_party/vkmemalloc/tnt/../include/vk_mem_alloc.h
+
+    # std::memcpy
+    sed -i "1i#include <cstring>" libs/gltfio/src/extended/TangentsJobExtended.cpp
+
+    # Add a detailed trace to an otherwise obscure script
+    sed -i "2iset -x" build/linux/combine-static-libs.sh
+
+    # Otherwise CMake fails to execute build/linux/combine-static-libs.sh
+    patchShebangs .
+
+    while IFS= read -r -d $'\0' path ; do
+      sed -i "s/$installTargetsPattern/\1 EXPORT filament_target /" "$path"
+    done < <( find libs/ -iname CMakeLists.txt -print0 )
+
+    grep "install(TARGETS" $(find -iname CMakeLists.txt)
+
+    cat << \EOF >> CMakeLists.txt
+      include(CMakePackageConfigHelpers)
+      configure_package_config_file(filament-config.cmake.in filament-config.cmake INSTALL_DESTINATION ''${CMAKE_INSTALL_LIBDIR}/cmake/filament)
+      install(
+        EXPORT filament_target FILE filament-targets.cmake
+        DESTINATION ''${CMAKE_INSTALL_LIBDIR}/cmake/''${PROJECT_NAME})
+    EOF
+    cat << \EOF >> filament-config.cmake.in
+    include("''${CMAKE_CURRENT_LIST_DIR}/imgui-targets.cmake")
+    EOF
+
+    cat libs/filameshio/CMakeLists.txt
+  '';
+
+  # installTargetsPattern = ''\(install(TARGETS[[:space:]]\+\([$][^$)[:space:]]\+\|[^)A-Z]\+\)\+[^)A-Z]*\)'';
+  installTargetsPattern = ''\(install(TARGETS[[:space:]]\+\([$][{]\?[^$)[:space:]]\+[}]\?[^[:space:])]*\|[^$}{)A-Z]\+\)[[:space:]]*\)'';
+
+  nativeBuildInputs = [
+    cmake
+    python3Packages.python
+    spirv-tools
+    spirv-cross
+  ];
+  buildInputs =
+    [
+      spirv-headers
+      glslang
+      # assimp
+      stb
+      draco
+      gtest
+      robin-map
+      meshoptimizer
+      # imgui
+    ]
+    ++ lib.optionals clangStdenv.hostPlatform.isLinux [
+      libGL
+      xorg.libX11
+      xorg.libXext
+      xorg.libXi
+      xorg.libXxf86vm
+    ];
+
+  # Upstream hard-codes -Werror someplace that's hard to identify
+  NIX_CFLAGS_COMPILE = [ "-Wno-error" ];
+
+  cmakeFlags = [
+    # https://github.com/isl-org/Open3D/blob/f7161f4949d1a9c2b016899d2f8c7bdbfd6bf6f9/3rdparty/filament/filament_build.cmake#L74C11-L74C50
+    (lib.cmakeFeature "FILAMENT_OPENGL_HANDLE_ARENA_SIZE_IN_MB" "20")
+  ];
+
+  meta = with lib; {
+    description = "Filament is a real-time physically based rendering engine for Android, iOS, Windows, Linux, macOS, and WebGL2";
+    homepage = "https://github.com/google/filament";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+    mainProgram = "filament";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
new file mode 100644
index 000000000000..c4434fad063f
--- /dev/null
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -0,0 +1,14 @@
+{
+  stdenv,
+  fetchzip,
+}:
+
+stdenv.mkDerivation {
+  name = "liblzf";
+  src = fetchzip {
+    urls = [
+      "http://dist.schmorp.de/liblzf/Attic/liblzf-3.6.tar.gz"
+    ];
+    hash = "sha256-m5MZfYAT9AtAXh2zk3lZasTfTGVbY8KWnyeftMaLanQ=";
+  };
+}
diff --git a/pkgs/by-name/op/open3d/package.nix b/pkgs/by-name/op/open3d/package.nix
new file mode 100644
index 000000000000..29ca145fc762
--- /dev/null
+++ b/pkgs/by-name/op/open3d/package.nix
@@ -0,0 +1,135 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  withPython ? false,
+  ispc,
+  jsoncpp,
+  vulkan-loader,
+  vulkan-headers,
+  glfw3,
+  xorg,
+  assimp,
+  blas,
+  curl,
+  eigen,
+  embree,
+  glew,
+  imgui,
+  nasm,
+  libjpeg,
+  filament,
+  libjpeg_turbo,
+  libpng,
+  libz,
+  liblzf,
+  msgpack,
+  nanoflann,
+  boringssl,
+  qhull,
+  stdgpu,
+  tbb,
+  draco,
+  vtk,
+  zeromq,
+  config,
+  cudaSupport ? false,
+}:
+
+let
+  buildPkg = p: p.__spliced.buildHost or p;
+in
+
+stdenv.mkDerivation rec {
+  pname = "open3d";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "isl-org";
+    repo = "Open3D";
+    rev = "v${version}";
+    hash = "sha256-VMykWYfWUzhG+Db1I/9D1GTKd3OzmSXvwzXwaZnu8uI=";
+  };
+
+  postPatch = ''
+    substituteInPlace "cmake/Open3DFetchISPCCompiler.cmake" \
+      --replace-fail \
+        'DOWNLOAD_DIR "''${OPEN3D_THIRD_PARTY_DOWNLOAD_DIR}/ispc"' \
+        '
+                DOWNLOAD_DIR "''${OPEN3D_THIRD_PARTY_DOWNLOAD_DIR}/ispc"
+                FIND_PACKAGE_ARGS ispc
+        '
+    cat << \EOF > 3rdparty/jsoncpp/jsoncpp.cmake
+    find_package(jsoncpp REQUIRED)
+    add_library(jsoncpp ALIAS jsoncpp_lib)
+    EOF
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ispc
+    nasm
+  ];
+
+  buildInputs = [
+    jsoncpp
+    assimp
+    blas
+    curl
+    eigen
+    embree
+    glew
+    glfw3
+    imgui
+    libjpeg
+    libjpeg_turbo
+    libpng
+    msgpack
+    nanoflann
+    boringssl
+    qhull
+    tbb
+    draco # tinygltf
+    vtk
+    vulkan-headers
+    vulkan-loader
+    xorg.libX11
+    xorg.libXrandr
+    xorg.libXinerama
+    xorg.libXcursor
+    zeromq
+    libz
+    liblzf
+    filament
+  ] ++ lib.optionals cudaSupport [ stdgpu ];
+
+  preConfigure = ''
+    # Set all of the USE_SYSTEM_* variables
+    while IFS= read name ; do
+      cmakeFlags+=" -D''${name}:BOOL=ON"
+    done < <(grep '\bUSE_SYSTEM[_a-zA-Z0-9]\+\b' --only-matching CMakeLists.txt)
+    export cmakeFlags
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_PYTHON_MODULE" withPython)
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
+    (lib.cmakeFeature "CMAKE_ISPC_COMPILER" (lib.getExe (buildPkg ispc)))
+    (lib.cmakeFeature "BORINGSSL_ROOT_DIR" "${lib.getDev boringssl}")
+
+    # Doesn't seem to generate a `*Config.cmake` file
+    (lib.cmakeFeature "filament_DIR" "${lib.getDev filament}")
+  ];
+
+  meta = {
+    description = "Open3D: A Modern Library for 3D Data Processing";
+    homepage = "https://github.com/isl-org/Open3D/";
+    changelog = "https://github.com/isl-org/Open3D/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+    mainProgram = "open3d";
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/by-name/st/stdgpu/package.nix b/pkgs/by-name/st/stdgpu/package.nix
new file mode 100644
index 000000000000..dedbfb3dd6a8
--- /dev/null
+++ b/pkgs/by-name/st/stdgpu/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "stdgpu";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "stotko";
+    repo = "stdgpu";
+    rev = version;
+    hash = "sha256-avjNeo5E/ENIVqpe+VxvH6QmbA3OVJ7TPjLUSt1qWkY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    description = "Stdgpu: Efficient STL-like Data Structures on the GPU";
+    homepage = "https://github.com/stotko/stdgpu";
+    changelog = "https://github.com/stotko/stdgpu/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+    mainProgram = "stdgpu";
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/boringssl/default.nix b/pkgs/development/libraries/boringssl/default.nix
index 9bb0967bd5c6..30e9bf71d98b 100644
--- a/pkgs/development/libraries/boringssl/default.nix
+++ b/pkgs/development/libraries/boringssl/default.nix
@@ -43,17 +43,25 @@ buildGoModule {
   # CMAKE_OSX_ARCHITECTURES is set to x86_64 by Nix, but it confuses boringssl on aarch64-linux.
   cmakeFlags = [ "-GNinja" ] ++ lib.optionals (stdenv.isLinux) [ "-DCMAKE_OSX_ARCHITECTURES=" ];
 
-  installPhase = ''
-    mkdir -p $bin/bin $dev $out/lib
+  installPhase = "ninjaInstallPhase";
+  postInstall = ''
+    [[ -d ''${!outputDev}/include ]] || exit 1
+    [[ -f ''${!outputBin}/bin/bssl ]] || exit 1
+    [[ -f ''${!outputLib}/lib/libssl.a ]] || exit 1
+    [[ -f ''${!outputLib}/lib/libcrypto.a ]] || exit 1
+    install --mode=444 decrepit/libdecrepit.a ''${!outputLib}/lib/libdecrepit.a
+  '';
+  # installPhase = ''
+  #   mkdir -p $bin/bin $dev $out/lib
 
-    mv tool/bssl $bin/bin
+  #   mv tool/bssl $bin/bin
 
-    mv ssl/libssl.a           $out/lib
-    mv crypto/libcrypto.a     $out/lib
-    mv decrepit/libdecrepit.a $out/lib
+  #   mv ssl/libssl.a           $out/lib
+  #   mv crypto/libcrypto.a     $out/lib
+  #   mv decrepit/libdecrepit.a $out/lib
 
-    mv ../include $dev
-  '';
+  #   mv ../include $dev
+  # '';
 
   outputs = [ "out" "bin" "dev" ];
 
diff --git a/pkgs/development/python-modules/fpsample/default.nix b/pkgs/development/python-modules/fpsample/default.nix
new file mode 100644
index 000000000000..476e17f304e5
--- /dev/null
+++ b/pkgs/development/python-modules/fpsample/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cargo,
+  patchelf,
+  rustPlatform,
+  rustc,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "fpsample";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "leonardodalinky";
+    repo = "fpsample";
+    rev = "v${version}";
+    hash = "sha256-3Z5CZsnXjVFYkUBs1hTNuMCr60HUHSgLueq6Ew0EgiI=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit src;
+    name = "${pname}-${version}";
+    hash = "sha256-rwy+co9QiURje0yj7/dw5wrgt/KMWO6DKHqWKcUwbYU=";
+  };
+
+  nativeBuildInputs = [
+    cargo
+    patchelf
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  dependencies = [ numpy ];
+
+  pythonImportsCheck = [ "fpsample" ];
+
+  meta = {
+    description = "Python efficient farthest point sampling (FPS) library. Compatible with numpy";
+    homepage = "https://github.com/leonardodalinky/fpsample";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+  };
+}
diff --git a/pkgs/development/python-modules/gsplat/default.nix b/pkgs/development/python-modules/gsplat/default.nix
new file mode 100644
index 000000000000..4bc3eef05ddc
--- /dev/null
+++ b/pkgs/development/python-modules/gsplat/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  glm,
+}:
+
+buildPythonPackage rec {
+  pname = "gsplat";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nerfstudio-project";
+    repo = "gsplat";
+    rev = "v${version}";
+    hash = "sha256-nORMH0KIeK4yQn6RSzF7Wf11WaV8mPPQKgfe5RZEvWU=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  buildInputs = [
+    glm
+  ];
+
+  pythonImportsCheck = [ "gsplat" ];
+
+  meta = with lib; {
+    description = "CUDA accelerated rasterization of gaussian splatting";
+    homepage = "https://github.com/nerfstudio-project/gsplat";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/nerfacc/default.nix b/pkgs/development/python-modules/nerfacc/default.nix
new file mode 100644
index 000000000000..70cb65daf45b
--- /dev/null
+++ b/pkgs/development/python-modules/nerfacc/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  stdenv,
+  wheel,
+  which,
+  torch,
+  rich,
+  typing-extensions,
+  config,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
+}:
+
+buildPythonPackage rec {
+  pname = "nerfacc";
+  version = "0.5.3";
+  pyproject = true;
+  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+
+  src = fetchFromGitHub {
+    owner = "nerfstudio-project";
+    repo = "nerfacc";
+    rev = "v${version}";
+    hash = "sha256-bXN4R+INs+RTjTkH2QbcZ97T9/rRyE2VwZvEeqYyY4M=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  nativeBuildInputs = lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+    which
+  ];
+
+  dependencies = [
+    torch
+    rich
+    typing-extensions
+  ];
+
+  buildInputs = [ (lib.getOutput "cxxdev" torch) ];
+
+  env =
+    {
+      BUILD_NO_CUDA = if cudaSupport then "0" else "1";
+    }
+    // lib.optionalAttrs cudaSupport {
+      CUDA_HOME = "${cudaPackages.cuda_nvcc.__spliced.buildHost or cudaPackages.cuda_nvcc}";
+      TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
+    };
+
+  pythonImportsCheck = [ "nerfacc" ];
+
+  meta = {
+    description = "A General NeRF Acceleration Toolbox in PyTorch";
+    homepage = "https://github.com/nerfstudio-project/nerfacc";
+    changelog = "https://github.com/nerfstudio-project/nerfacc/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+  };
+}
diff --git a/pkgs/development/python-modules/nerfstudio/default.nix b/pkgs/development/python-modules/nerfstudio/default.nix
new file mode 100644
index 000000000000..945ea2b41f6b
--- /dev/null
+++ b/pkgs/development/python-modules/nerfstudio/default.nix
@@ -0,0 +1,203 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  appdirs,
+  av,
+  awscli,
+  comet-ml ? null,
+  cryptography,
+  fpsample,
+  gdown,
+  gsplat,
+  h5py,
+  imageio,
+  importlib-metadata,
+  ipywidgets,
+  jaxtyping,
+  jupyterlab,
+  matplotlib,
+  mediapy,
+  msgpack,
+  msgpack-numpy,
+  nerfacc,
+  newrawpy,
+  ninja,
+  nuscenes-devkit,
+  open3d,
+  opencv-python,
+  packaging,
+  pathos,
+  pillow,
+  plotly,
+  protobuf,
+  pymeshlab,
+  pyngrok,
+  pyquaternion,
+  python-socketio,
+  pytorch-msssim,
+  rawpy,
+  requests,
+  rich,
+  scikit-image,
+  splines,
+  tensorboard,
+  timm,
+  torch,
+  torchmetrics,
+  torchvision,
+  trimesh,
+  typing-extensions,
+  tyro,
+  viser,
+  wandb,
+  xatlas,
+  diffusers,
+  opencv-stubs,
+  pre-commit,
+  projectaria-tools,
+  pycolmap,
+  pyright,
+  pytest,
+  pytest-xdist,
+  ruff,
+  sshconf,
+  transformers,
+  typeguard,
+  furo,
+  ipython,
+  myst-nb,
+  nbconvert,
+  nbformat,
+  readthedocs-sphinx-search,
+  sphinx,
+  sphinx-argparse,
+  sphinx-copybutton,
+  sphinx-design,
+  sphinxemoji,
+  sphinxext-opengraph,
+  accelerate,
+  bitsandbytes,
+  sentencepiece,
+}:
+
+buildPythonPackage rec {
+  pname = "nerfstudio";
+  version = "1.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nerfstudio-project";
+    repo = "nerfstudio";
+    rev = "v${version}";
+    hash = "sha256-/RUzs/8gDxdel0L3Gif+1d2dpcUNAAYZuSwmHfhjZrI=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    appdirs
+    av
+    awscli
+    comet-ml
+    cryptography
+    fpsample
+    gdown
+    gsplat
+    h5py
+    imageio
+    importlib-metadata
+    ipywidgets
+    jaxtyping
+    jupyterlab
+    matplotlib
+    mediapy
+    msgpack
+    msgpack-numpy
+    nerfacc
+    newrawpy
+    ninja
+    nuscenes-devkit
+    open3d
+    opencv-python
+    packaging
+    pathos
+    pillow
+    plotly
+    protobuf
+    pymeshlab
+    pyngrok
+    pyquaternion
+    python-socketio
+    pytorch-msssim
+    rawpy
+    requests
+    rich
+    scikit-image
+    splines
+    tensorboard
+    timm
+    torch
+    torchmetrics
+    torchvision
+    trimesh
+    typing-extensions
+    tyro
+    viser
+    wandb
+    xatlas
+  ];
+
+  passthru.optional-dependencies = {
+    dev = [
+      diffusers
+      opencv-stubs
+      pre-commit
+      projectaria-tools
+      pycolmap
+      pyright
+      pytest
+      pytest-xdist
+      ruff
+      sshconf
+      torch
+      transformers
+      typeguard
+    ];
+    docs = [
+      furo
+      ipython
+      myst-nb
+      nbconvert
+      nbformat
+      readthedocs-sphinx-search
+      sphinx
+      sphinx-argparse
+      sphinx-copybutton
+      sphinx-design
+      sphinxemoji
+      sphinxext-opengraph
+    ];
+    gen = [
+      accelerate
+      bitsandbytes
+      diffusers
+      sentencepiece
+      transformers
+    ];
+  };
+
+  pythonImportsCheck = [ "nerfstudio" ];
+
+  meta = {
+    description = "A collaboration friendly studio for NeRFs";
+    homepage = "https://github.com/nerfstudio-project/nerfstudio";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SomeoneSerge ];
+  };
+}
diff --git a/pkgs/development/python-modules/newrawpy/default.nix b/pkgs/development/python-modules/newrawpy/default.nix
new file mode 100644
index 000000000000..7b0d4d6b58bb
--- /dev/null
+++ b/pkgs/development/python-modules/newrawpy/default.nix
@@ -0,0 +1,39 @@
+# Introduced as a dependency for python3Packages.nerfstudio
+
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "newrawpy";
+  version = "1.0.0b0";
+  pyproject = true;
+
+  # Using PyPi because there are no git tags on GitHub
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/oCrFqLMX3YNEsEwYFuUhGdGwXddJLQNg55PumVc5V8=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  pythonImportsCheck = [ "newrawpy" ];
+
+  meta = with lib; {
+    description = "RAW image processing for Python, a wrapper for libraw";
+    homepage = "https://pypi.org/project/newrawpy/";
+    license = licenses.unfree; # FIXME: nix-init did not found a license
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/nuscenes-devkit/default.nix b/pkgs/development/python-modules/nuscenes-devkit/default.nix
new file mode 100644
index 000000000000..7903541b7f42
--- /dev/null
+++ b/pkgs/development/python-modules/nuscenes-devkit/default.nix
@@ -0,0 +1,68 @@
+# Introduced as a dependency for python3Packages.nerfstudio
+
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  setuptools,
+  wheel,
+  cachetools,
+  descartes,
+  fire,
+  matplotlib,
+  numpy,
+  opencv4,
+  pillow,
+  pyquaternion,
+  scikit-learn,
+  scipy,
+  shapely,
+  tqdm,
+  parameterized,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nuscenes-devkit";
+  version = "1.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nutonomy";
+    repo = "nuscenes-devkit";
+    rev = version;
+    hash = "sha256-1EW/9KZskWI+BXhHs2aiX+OfiJY3aGrqyRweQ7gTLZU=";
+  };
+
+  sourceRoot = "${src.name}/setup";
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    cachetools
+    descartes
+    fire
+    matplotlib
+    numpy
+    opencv4
+    pillow
+    pyquaternion
+    scikit-learn
+    scipy
+    shapely
+    tqdm
+    parameterized
+  ];
+
+  meta = {
+    description = "The devkit of the nuScenes dataset";
+    homepage = "https://github.com/nutonomy/nuscenes-devkit";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SomeoneSerge  ];
+    mainProgram = "nuscenes-devkit";
+  };
+}
diff --git a/pkgs/tools/graphics/spirv-cross/default.nix b/pkgs/tools/graphics/spirv-cross/default.nix
index aec81ac9c406..89cd1ad25adb 100644
--- a/pkgs/tools/graphics/spirv-cross/default.nix
+++ b/pkgs/tools/graphics/spirv-cross/default.nix
@@ -11,6 +11,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-UEXKzx1NXCInOnI96Z1hfrpyoWdb3BOGEKstX1gVzIo=";
   };
 
+  # Modify the cmake export's installation path for cmake's setup hook to detect it
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace \
+        ' ''${CMAKE_INSTALL_DATAROOTDIR}/''${config_name}/cmake' \
+        ' ''${CMAKE_INSTALL_DATAROOTDIR}/cmake/''${config_name}'
+  '';
+
   nativeBuildInputs = [ cmake python3 ];
 
   postFixup = ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed6b0afba04e..139e4c9d6374 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4532,6 +4532,8 @@ self: super: with self; {
 
   fpdf2 = callPackage ../development/python-modules/fpdf2 { };
 
+  fpsample = callPackage ../development/python-modules/fpsample { };
+
   fpylll = callPackage ../development/python-modules/fpylll { };
 
   fpyutils = callPackage ../development/python-modules/fpyutils { };
@@ -5212,6 +5214,8 @@ self: super: with self; {
 
   gsm0338 = callPackage ../development/python-modules/gsm0338 { };
 
+  gsplat = callPackage ../development/python-modules/gsplat { };
+
   gspread = callPackage ../development/python-modules/gspread { };
 
   gssapi = callPackage ../development/python-modules/gssapi {
@@ -8762,6 +8766,10 @@ self: super: with self; {
 
   neoteroi-mkdocs = callPackage ../development/python-modules/neoteroi-mkdocs { };
 
+  nerfacc = callPackage ../development/python-modules/nerfacc { };
+
+  nerfstudio = callPackage ../development/python-modules/nerfstudio { };
+
   nessclient = callPackage ../development/python-modules/nessclient { };
 
   nest = toPythonModule(pkgs.nest-mpi.override { withPython = true; python3 = python; });
@@ -8808,6 +8816,8 @@ self: super: with self; {
 
   newick = callPackage ../development/python-modules/newick { };
 
+  newrawpy = callPackage ../development/python-modules/newrawpy { };
+
   nexia = callPackage ../development/python-modules/nexia { };
 
   nextcloudmonitor = callPackage ../development/python-modules/nextcloudmonitor { };
@@ -9012,6 +9022,8 @@ self: super: with self; {
 
   nunavut = callPackage ../development/python-modules/nunavut { };
 
+  nuscenes-devkit = callPackages ../development/python-modules/nuscenes-devkit { };
+
   nutils = callPackage ../development/python-modules/nutils { };
 
   nvchecker = callPackage ../development/python-modules/nvchecker { };
