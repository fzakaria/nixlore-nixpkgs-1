From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] loot: 0.22.1 -> 0.22.4
Date: Wed, 29 Nov 2023 20:43:57 +0000
Message-ID: <271028.patch.dfcae8cb3c3d@nixpkgs.nixlore.dev>
In-Reply-To: <271028@nixpkgs.nixlore.dev>
References: <271028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271028/commits/dfcae8cb3c3d17238d69dda37e6273df37188cf6
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minizip-ng: 4.0.1 -> 4.0.5
spdlog: 1.12.0 -> 1.14.1
ValveFileVDF: 3ed733cac6d0306e39d228d4a00311adfcc682f6 -> c8adfc29e62cc980b595e965bedfb239087647ff
---
 .../lo/loot/do-not-copy-test-resources.patch  | 38 +++----
 pkgs/by-name/lo/loot/package.nix              | 60 ++++++-----
 .../lo/loot/remove-external-projects.patch    | 99 -------------------
 3 files changed, 57 insertions(+), 140 deletions(-)
 delete mode 100644 pkgs/by-name/lo/loot/remove-external-projects.patch

diff --git a/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch b/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch
index 2c11f9ddb09e..701626264b4a 100644
--- a/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch
+++ b/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch
@@ -1,35 +1,35 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e67328dd..920a3115 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -635,37 +635,6 @@ if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
+diff --git a/cmake/tests.cmake b/cmake/tests.cmake
+index 8cecebd4..fced2cc5 100644
+--- a/cmake/tests.cmake
++++ b/cmake/tests.cmake
+@@ -219,37 +219,6 @@ if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
              COMMAND ${QT_DIR}/bin/windeployqt $<TARGET_FILE:loot_gui_tests>
              COMMENT "Running windeployqt...")
      endif()
 -else()
 -    set(LOOT_QT_TEST_RESOURCES
--        libicudata.so.56
--        libicudata.so.56.1
--        libicui18n.so.56
--        libicui18n.so.56.1
--        libicuuc.so.56
--        libicuuc.so.56.1
+-        libicudata.so.73
+-        libicudata.so.73.2
+-        libicui18n.so.73
+-        libicui18n.so.73.2
+-        libicuuc.so.73
+-        libicuuc.so.73.2
 -        libQt6Core.so.6
--        libQt6Core.so.6.5.3
+-        libQt6Core.so.6.7.0
 -        libQt6DBus.so.6
--        libQt6DBus.so.6.5.3
+-        libQt6DBus.so.6.7.0
 -        libQt6Gui.so.6
--        libQt6Gui.so.6.5.3
+-        libQt6Gui.so.6.7.0
 -        libQt6Network.so.6
--        libQt6Network.so.6.5.3
+-        libQt6Network.so.6.7.0
 -        libQt6Test.so.6
--        libQt6Test.so.6.5.3
+-        libQt6Test.so.6.7.0
 -        libQt6Widgets.so.6
--        libQt6Widgets.so.6.5.3
+-        libQt6Widgets.so.6.7.0
 -        libQt6XcbQpa.so.6
--        libQt6XcbQpa.so.6.5.3
+-        libQt6XcbQpa.so.6.7.0
 -        libQt6OpenGL.so.6
--        libQt6OpenGL.so.6.5.3)
+-        libQt6OpenGL.so.6.7.0)
 -
 -    foreach(TEST_RESOURCE ${LOOT_QT_TEST_RESOURCES})
 -        add_custom_command(TARGET loot_gui_tests POST_BUILD
diff --git a/pkgs/by-name/lo/loot/package.nix b/pkgs/by-name/lo/loot/package.nix
index 0e0f91b8cafc..4c8ea2802428 100644
--- a/pkgs/by-name/lo/loot/package.nix
+++ b/pkgs/by-name/lo/loot/package.nix
@@ -17,52 +17,61 @@
 
 let
 
-  GTest = fetchurl {
-    url = "https://github.com/google/googletest/archive/v1.14.0.tar.gz";
-    hash = "sha256-itWYxzrXluDYKAsILOvYKmMNc+c808cAV5OKZQG7pdc=";
+  GTest = fetchFromGitHub {
+    owner = "google";
+    repo = "googletest";
+    rev = "v1.14.0";
+    hash = "sha256-t0RchAHTJbuI5YW4uyBPykTvcjy90JW9AOPNjIhwh6U=";
   };
 
   # TODO use pkgs.minizip-ng (cmakeFlags = [ "-DMINIZIP_NG_LIBRARIES=${minizip-ng}/lib/libminizip-ng.so" ])
   # /build/source/src/gui/backup.cpp:28:10: fatal error: mz.h: No such file or directory
-  minizip-ng = fetchurl {
-    url = "https://github.com/zlib-ng/minizip-ng/archive/refs/tags/4.0.1.tar.gz";
-    hash = "sha256-Y+R6K026wNpQH0P02nTxGN+z7w3uD/u+iUKCcQAiYPg=";
+  minizip-ng = fetchFromGitHub {
+    owner = "zlib-ng";
+    repo = "minizip-ng";
+    rev = "4.0.5";
+    hash = "sha256-f37IcSeMXS1Yp6Q6vxYCRjStdCSMVLJGR7ZPr4gm/VE=";
   };
 
-  testing-plugins = fetchurl {
-    url = "https://github.com/Ortham/testing-plugins/archive/1.4.1.tar.gz";
-    hash = "sha256-V/gklac3ATwbgo1D++h+3LV3aPhcZBbo0X8nPWkmkc8=";
+  # TODO use pkgs.spdlog
+  spdlog = fetchFromGitHub {
+    owner = "gabime";
+    repo = "spdlog";
+    rev = "v1.14.1";
+    hash = "sha256-F7khXbMilbh5b+eKnzcB0fPPWQqUHqAYPWJb83OnUKQ=";
   };
 
-  # TODO use pkgs.spdlog
-  spdlog = fetchurl {
-    url = "https://github.com/gabime/spdlog/archive/v1.12.0.tar.gz";
-    hash = "sha256-Tczy0Q9BDB4v6v+Jlmv8SaGrsp728IJGM1sRDgAeCak=";
+  testing-plugins = fetchFromGitHub {
+    owner = "Ortham";
+    repo = "testing-plugins";
+    rev = "1.4.1";
+    hash = "sha256-R36jKArrslbGKOSnDyIeckSEgF1hIQmBloSH+Z8ZS9k=";
   };
 
+  # ExternalProject tries to re-download tarballs if their hashes do not match.
+
   ValveFileVDF = fetchurl {
-    url = "https://github.com/TinyTinni/ValveFileVDF/archive/3ed733cac6d0306e39d228d4a00311adfcc682f6.tar.gz";
-    hash = "sha256-P5OvndpqXuvVM5jlcrd+ucpIjn1CJUPdVxvuCOMdtIE=";
+    url = "https://github.com/TinyTinni/ValveFileVDF/archive/c8adfc29e62cc980b595e965bedfb239087647ff.tar.gz";
+    hash = "sha256-SKB4/x42DZwiF8m9LrdmkooCNLc7sr1FjQTGRkRmlVA=";
   };
 
 in
 
 stdenv.mkDerivation rec {
   pname = "loot";
-  version = "0.22.1";
+  version = "0.22.4";
 
   src = fetchFromGitHub {
     owner = "loot";
     repo = pname;
     rev = version;
-    hash = "sha256-82KgpLN7KOgxR2qpU4U1z+xg/Ww2nvio63eB3X7evU4=";
+    hash = "sha256-qtbqYLxpjXYBs5xx0th5fUbrCixztO0ZhhP5u59GEkg=";
     # CMakeLists.txt gets the version string from HEAD
     leaveDotGit = true;
   };
 
   patches = [
     ./boost-shared.patch
-    ./remove-external-projects.patch
     ./do-not-copy-test-resources.patch
   ];
 
@@ -74,10 +83,6 @@ stdenv.mkDerivation rec {
   '' + lib.concatMapStrings (tarball: ''
     ln -s ${tarball} build/external/src/${baseNameOf tarball.url}
   '') [
-    GTest
-    minizip-ng
-    testing-plugins
-    spdlog
     ValveFileVDF
   ];
 
@@ -103,8 +108,19 @@ stdenv.mkDerivation rec {
     "-DLIBLOOT_SHARED_LIBRARY=${libloot}/lib/libloot.so"
     "-DZLIB_ROOT=${zlib}"
     "-DZLIB_LIBRARY=${zlib}/lib/libz.so"
+    "-DFETCHCONTENT_SOURCE_DIR_GTEST=${GTest}"
+    "-DFETCHCONTENT_SOURCE_DIR_MINIZIP=${minizip-ng}"
+    "-DFETCHCONTENT_SOURCE_DIR_SPDLOG=${spdlog}"
+    # testing-plugins must be writable so we copy it and add it to cmakeFlags in preConfigure
   ];
 
+  preConfigure = ''
+    tmp=$(mktemp -d)
+    cp -r ${testing-plugins} "$tmp/testing-plugins"
+    chmod -R u+w "$tmp/testing-plugins"
+    cmakeFlags="$cmakeFlags -DFETCHCONTENT_SOURCE_DIR_TESTING-PLUGINS=$tmp/testing-plugins"
+  '';
+
   doCheck = true;
 
   checkPhase = ''
diff --git a/pkgs/by-name/lo/loot/remove-external-projects.patch b/pkgs/by-name/lo/loot/remove-external-projects.patch
deleted file mode 100644
index 8aa981efd664..000000000000
--- a/pkgs/by-name/lo/loot/remove-external-projects.patch
+++ /dev/null
@@ -1,99 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a98c3213..e7992051 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -68,53 +68,6 @@ ExternalProject_Get_Property(GTest SOURCE_DIR BINARY_DIR)
- set(GTEST_INCLUDE_DIRS "${SOURCE_DIR}/googletest/include")
- set(GTEST_LIBRARIES "${BINARY_DIR}/lib/${CMAKE_CFG_INTDIR}/${CMAKE_STATIC_LIBRARY_PREFIX}gtest$<$<CONFIG:Debug>:d>${CMAKE_STATIC_LIBRARY_SUFFIX}")
- 
--if(NOT DEFINED LIBLOOT_URL)
--    if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
--        set(LIBLOOT_URL "https://github.com/loot/libloot/releases/download/0.22.1/libloot-0.22.1-win64.7z")
--        set(LIBLOOT_HASH "SHA256=7575c369602b96088fdcdf2971372868e270ec8f755ee8f2e996382d4c62fc42")
--    else()
--        set(LIBLOOT_URL "https://github.com/loot/libloot/releases/download/0.22.1/libloot-0.22.1-Linux.tar.xz")
--        set(LIBLOOT_HASH "SHA256=ad1c36bf3d314a9b6493d5a64ecf4969e719a66a9c3a0a9ea3fbd5d127243d9a")
--    endif()
--endif()
--
--ExternalProject_Add(libloot
--    PREFIX "external"
--    URL ${LIBLOOT_URL}
--    URL_HASH ${LIBLOOT_HASH}
--    CONFIGURE_COMMAND ""
--    BUILD_COMMAND ""
--    INSTALL_COMMAND "")
--ExternalProject_Get_Property(libloot SOURCE_DIR)
--set(LIBLOOT_INCLUDE_DIRS "${SOURCE_DIR}/include")
--if(CMAKE_SYSTEM_NAME STREQUAL "Windows" AND NOT CMAKE_HOST_SYSTEM_NAME STREQUAL "Windows")
--    set(LIBLOOT_STATIC_LIBRARY "${SOURCE_DIR}/${CMAKE_STATIC_LIBRARY_PREFIX}loot.dll${CMAKE_STATIC_LIBRARY_SUFFIX}")
--else()
--    set(LIBLOOT_STATIC_LIBRARY "${SOURCE_DIR}/${CMAKE_STATIC_LIBRARY_PREFIX}loot${CMAKE_STATIC_LIBRARY_SUFFIX}")
--endif()
--set(LIBLOOT_SHARED_LIBRARY "${SOURCE_DIR}/${CMAKE_SHARED_LIBRARY_PREFIX}loot${CMAKE_SHARED_LIBRARY_SUFFIX}")
--
--if(CMAKE_SYSTEM_NAME STREQUAL "Windows" AND CMAKE_HOST_SYSTEM_NAME STREQUAL "Windows")
--    set(ZLIB_LIB_NAME "zlibstatic$<$<CONFIG:Debug>:d>${CMAKE_STATIC_LIBRARY_SUFFIX}")
--elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
--    set(ZLIB_LIB_NAME "${CMAKE_STATIC_LIBRARY_PREFIX}zlibstatic$<$<CONFIG:Debug>:d>${CMAKE_STATIC_LIBRARY_SUFFIX}")
--else()
--    set(ZLIB_LIB_NAME "${CMAKE_STATIC_LIBRARY_PREFIX}z${CMAKE_STATIC_LIBRARY_SUFFIX}")
--endif()
--
--ExternalProject_Add(zlib
--    PREFIX "external"
--    URL "https://github.com/madler/zlib/archive/refs/tags/v1.3.tar.gz"
--    URL_HASH "SHA256=b5b06d60ce49c8ba700e0ba517fa07de80b5d4628a037f4be8ad16955be7a7c0"
--    CMAKE_ARGS
--        -DCMAKE_TOOLCHAIN_FILE=${CMAKE_TOOLCHAIN_FILE}
--    INSTALL_COMMAND ""
--    BUILD_IN_SOURCE TRUE)
--ExternalProject_Get_Property(zlib SOURCE_DIR BINARY_DIR)
--set(ZLIB_ROOT ${SOURCE_DIR})
--set(ZLIB_LIBRARY
--    "${BINARY_DIR}/${CMAKE_CFG_INTDIR}/${ZLIB_LIB_NAME}")
--
- ExternalProject_Add(minizip-ng
-     PREFIX "external"
-     URL "https://github.com/zlib-ng/minizip-ng/archive/refs/tags/4.0.1.tar.gz"
-@@ -134,8 +87,7 @@ ExternalProject_Add(minizip-ng
-         -DZLIB_ROOT=${ZLIB_ROOT}
-         -DZLIB_LIBRARY=${ZLIB_LIBRARY}
-         -DCMAKE_TOOLCHAIN_FILE=${CMAKE_TOOLCHAIN_FILE}
--    INSTALL_COMMAND ""
--    DEPENDS zlib)
-+    INSTALL_COMMAND "")
- ExternalProject_Get_Property(minizip-ng SOURCE_DIR BINARY_DIR)
- set(MINIZIP_NG_INCLUDE_DIRS "${SOURCE_DIR}")
- set(MINIZIP_NG_LIBRARIES
-@@ -150,13 +102,6 @@ ExternalProject_Add(testing-plugins
-     BUILD_COMMAND ""
-     INSTALL_COMMAND "")
- 
--FetchContent_Declare(
--    tomlplusplus
--    URL "https://github.com/marzer/tomlplusplus/archive/v3.3.0.tar.gz"
--    URL_HASH "SHA256=fc1a5eb410f3c67e90e5ad1264a1386d020067cfb01b633cc8c0441789aa6cf2"
--)
--FetchContent_MakeAvailable(tomlplusplus)
--
- ExternalProject_Add(spdlog
-     PREFIX "external"
-     URL "https://github.com/gabime/spdlog/archive/v1.12.0.tar.gz"
-@@ -484,14 +429,14 @@ endif()
- 
- # Build Qt application.
- add_executable(LOOT ${LOOT_ALL_SOURCES})
--add_dependencies(LOOT libloot minizip-ng spdlog ValveFileVDF OGDF)
-+add_dependencies(LOOT ValveFileVDF)
- target_link_libraries(LOOT PRIVATE
-     Qt::Widgets Qt::Network Boost::locale ${MINIZIP_NG_LIBRARIES} ${OGDF_LIBRARIES})
- 
- # Build application tests.
- add_executable(loot_gui_tests ${LOOT_GUI_TESTS_ALL_SOURCES})
- add_dependencies(loot_gui_tests
--    libloot minizip-ng spdlog ValveFileVDF GTest testing-plugins)
-+    ValveFileVDF GTest testing-plugins)
- target_link_libraries(loot_gui_tests PRIVATE
-     Qt::Widgets Qt::Network Qt::Test Boost::locale ${MINIZIP_NG_LIBRARIES} ${GTEST_LIBRARIES})
- 
