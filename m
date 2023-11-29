From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] loot: init at 0.22.1
Date: Wed, 29 Nov 2023 20:43:53 +0000
Message-ID: <271028.patch.80afa0492fb9@nixpkgs.nixlore.dev>
In-Reply-To: <271028@nixpkgs.nixlore.dev>
References: <271028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271028/commits/80afa0492fb9547ef8fe4fb20f03d1be3187180d
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loot/boost-shared.patch       |  12 ++
 .../lo/loot/do-not-copy-test-resources.patch  |  42 ++++++
 pkgs/by-name/lo/loot/package.nix              | 140 ++++++++++++++++++
 .../lo/loot/remove-external-projects.patch    |  99 +++++++++++++
 4 files changed, 293 insertions(+)
 create mode 100644 pkgs/by-name/lo/loot/boost-shared.patch
 create mode 100644 pkgs/by-name/lo/loot/do-not-copy-test-resources.patch
 create mode 100644 pkgs/by-name/lo/loot/package.nix
 create mode 100644 pkgs/by-name/lo/loot/remove-external-projects.patch

diff --git a/pkgs/by-name/lo/loot/boost-shared.patch b/pkgs/by-name/lo/loot/boost-shared.patch
new file mode 100644
index 000000000000..99bd815a9f48
--- /dev/null
+++ b/pkgs/by-name/lo/loot/boost-shared.patch
@@ -0,0 +1,12 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e67328dd..a98c3213 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -42,7 +42,6 @@ configure_file("${CMAKE_SOURCE_DIR}/src/gui/version.cpp.in"
+ # External Projects
+ ##############################
+ 
+-set(Boost_USE_STATIC_LIBS ON)
+ set(Boost_USE_MULTITHREADED ON)
+ set(Boost_USE_STATIC_RUNTIME OFF)
+ 
diff --git a/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch b/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch
new file mode 100644
index 000000000000..2c11f9ddb09e
--- /dev/null
+++ b/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch
@@ -0,0 +1,42 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e67328dd..920a3115 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -635,37 +635,6 @@ if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
+             COMMAND ${QT_DIR}/bin/windeployqt $<TARGET_FILE:loot_gui_tests>
+             COMMENT "Running windeployqt...")
+     endif()
+-else()
+-    set(LOOT_QT_TEST_RESOURCES
+-        libicudata.so.56
+-        libicudata.so.56.1
+-        libicui18n.so.56
+-        libicui18n.so.56.1
+-        libicuuc.so.56
+-        libicuuc.so.56.1
+-        libQt6Core.so.6
+-        libQt6Core.so.6.5.3
+-        libQt6DBus.so.6
+-        libQt6DBus.so.6.5.3
+-        libQt6Gui.so.6
+-        libQt6Gui.so.6.5.3
+-        libQt6Network.so.6
+-        libQt6Network.so.6.5.3
+-        libQt6Test.so.6
+-        libQt6Test.so.6.5.3
+-        libQt6Widgets.so.6
+-        libQt6Widgets.so.6.5.3
+-        libQt6XcbQpa.so.6
+-        libQt6XcbQpa.so.6.5.3
+-        libQt6OpenGL.so.6
+-        libQt6OpenGL.so.6.5.3)
+-
+-    foreach(TEST_RESOURCE ${LOOT_QT_TEST_RESOURCES})
+-        add_custom_command(TARGET loot_gui_tests POST_BUILD
+-            COMMAND ${CMAKE_COMMAND} -E copy_if_different
+-                "${QT_DIR}/lib/${TEST_RESOURCE}"
+-                $<TARGET_FILE_DIR:loot_gui_tests>/${TEST_RESOURCE})
+-    endforeach()
+ endif()
+ 
+ # Copy the API binary to the build directory.
diff --git a/pkgs/by-name/lo/loot/package.nix b/pkgs/by-name/lo/loot/package.nix
new file mode 100644
index 000000000000..0e0f91b8cafc
--- /dev/null
+++ b/pkgs/by-name/lo/loot/package.nix
@@ -0,0 +1,140 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchurl
+, boost
+, cmake
+, git
+, libloot
+, ogdf
+, pkg-config
+, qt6Packages
+, tbb_2021_11
+, tomlplusplus
+, xdg-utils
+, zlib
+}:
+
+let
+
+  GTest = fetchurl {
+    url = "https://github.com/google/googletest/archive/v1.14.0.tar.gz";
+    hash = "sha256-itWYxzrXluDYKAsILOvYKmMNc+c808cAV5OKZQG7pdc=";
+  };
+
+  # TODO use pkgs.minizip-ng (cmakeFlags = [ "-DMINIZIP_NG_LIBRARIES=${minizip-ng}/lib/libminizip-ng.so" ])
+  # /build/source/src/gui/backup.cpp:28:10: fatal error: mz.h: No such file or directory
+  minizip-ng = fetchurl {
+    url = "https://github.com/zlib-ng/minizip-ng/archive/refs/tags/4.0.1.tar.gz";
+    hash = "sha256-Y+R6K026wNpQH0P02nTxGN+z7w3uD/u+iUKCcQAiYPg=";
+  };
+
+  testing-plugins = fetchurl {
+    url = "https://github.com/Ortham/testing-plugins/archive/1.4.1.tar.gz";
+    hash = "sha256-V/gklac3ATwbgo1D++h+3LV3aPhcZBbo0X8nPWkmkc8=";
+  };
+
+  # TODO use pkgs.spdlog
+  spdlog = fetchurl {
+    url = "https://github.com/gabime/spdlog/archive/v1.12.0.tar.gz";
+    hash = "sha256-Tczy0Q9BDB4v6v+Jlmv8SaGrsp728IJGM1sRDgAeCak=";
+  };
+
+  ValveFileVDF = fetchurl {
+    url = "https://github.com/TinyTinni/ValveFileVDF/archive/3ed733cac6d0306e39d228d4a00311adfcc682f6.tar.gz";
+    hash = "sha256-P5OvndpqXuvVM5jlcrd+ucpIjn1CJUPdVxvuCOMdtIE=";
+  };
+
+in
+
+stdenv.mkDerivation rec {
+  pname = "loot";
+  version = "0.22.1";
+
+  src = fetchFromGitHub {
+    owner = "loot";
+    repo = pname;
+    rev = version;
+    hash = "sha256-82KgpLN7KOgxR2qpU4U1z+xg/Ww2nvio63eB3X7evU4=";
+    # CMakeLists.txt gets the version string from HEAD
+    leaveDotGit = true;
+  };
+
+  patches = [
+    ./boost-shared.patch
+    ./remove-external-projects.patch
+    ./do-not-copy-test-resources.patch
+  ];
+
+  # prefetch remaining ExternalProjects
+  postPatch = ''
+    substituteInPlace src/gui/qt/helpers.cpp --replace-fail /usr/bin/xdg-open ${xdg-utils}/bin/xdg-open
+
+    mkdir -p build/external/src
+  '' + lib.concatMapStrings (tarball: ''
+    ln -s ${tarball} build/external/src/${baseNameOf tarball.url}
+  '') [
+    GTest
+    minizip-ng
+    testing-plugins
+    spdlog
+    ValveFileVDF
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    git
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+    tomlplusplus
+  ];
+
+  buildInputs = [
+    boost
+    libloot
+    ogdf
+    qt6Packages.qtbase
+    tbb_2021_11
+    xdg-utils
+  ];
+
+  cmakeFlags = [
+    "-Dtomlplusplus_SOURCE_DIR=${tomlplusplus}"
+    "-DLIBLOOT_SHARED_LIBRARY=${libloot}/lib/libloot.so"
+    "-DZLIB_ROOT=${zlib}"
+    "-DZLIB_LIBRARY=${zlib}/lib/libz.so"
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    # GetPreferredUILanguages.shouldReturnAtLeastOneLanguage needs a locale
+    ./loot_gui_tests --gtest_filter='-GetPreferredUILanguages.shouldReturnAtLeastOneLanguage'
+    LANG=en_US.UTF-8 ./loot_gui_tests --gtest_filter='GetPreferredUILanguages.shouldReturnAtLeastOneLanguage'
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm 755 LOOT "$out/bin/LOOT"
+
+    runHook postInstall
+  '';
+
+  # run after qt6Packages.wrapQtAppsHook, so only one wrapper is created
+  postFixup = ''
+    ln -s LOOT "$out/bin/loot"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/loot/loot";
+    description = "A modding utility for Starfield and some Elder Scrolls and Fallout games";
+    license = licenses.gpl3Plus;
+    mainProgram = "LOOT";
+    maintainers = with maintainers; [ schnusch ];
+  };
+}
diff --git a/pkgs/by-name/lo/loot/remove-external-projects.patch b/pkgs/by-name/lo/loot/remove-external-projects.patch
new file mode 100644
index 000000000000..8aa981efd664
--- /dev/null
+++ b/pkgs/by-name/lo/loot/remove-external-projects.patch
@@ -0,0 +1,99 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index a98c3213..e7992051 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -68,53 +68,6 @@ ExternalProject_Get_Property(GTest SOURCE_DIR BINARY_DIR)
+ set(GTEST_INCLUDE_DIRS "${SOURCE_DIR}/googletest/include")
+ set(GTEST_LIBRARIES "${BINARY_DIR}/lib/${CMAKE_CFG_INTDIR}/${CMAKE_STATIC_LIBRARY_PREFIX}gtest$<$<CONFIG:Debug>:d>${CMAKE_STATIC_LIBRARY_SUFFIX}")
+ 
+-if(NOT DEFINED LIBLOOT_URL)
+-    if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
+-        set(LIBLOOT_URL "https://github.com/loot/libloot/releases/download/0.22.1/libloot-0.22.1-win64.7z")
+-        set(LIBLOOT_HASH "SHA256=7575c369602b96088fdcdf2971372868e270ec8f755ee8f2e996382d4c62fc42")
+-    else()
+-        set(LIBLOOT_URL "https://github.com/loot/libloot/releases/download/0.22.1/libloot-0.22.1-Linux.tar.xz")
+-        set(LIBLOOT_HASH "SHA256=ad1c36bf3d314a9b6493d5a64ecf4969e719a66a9c3a0a9ea3fbd5d127243d9a")
+-    endif()
+-endif()
+-
+-ExternalProject_Add(libloot
+-    PREFIX "external"
+-    URL ${LIBLOOT_URL}
+-    URL_HASH ${LIBLOOT_HASH}
+-    CONFIGURE_COMMAND ""
+-    BUILD_COMMAND ""
+-    INSTALL_COMMAND "")
+-ExternalProject_Get_Property(libloot SOURCE_DIR)
+-set(LIBLOOT_INCLUDE_DIRS "${SOURCE_DIR}/include")
+-if(CMAKE_SYSTEM_NAME STREQUAL "Windows" AND NOT CMAKE_HOST_SYSTEM_NAME STREQUAL "Windows")
+-    set(LIBLOOT_STATIC_LIBRARY "${SOURCE_DIR}/${CMAKE_STATIC_LIBRARY_PREFIX}loot.dll${CMAKE_STATIC_LIBRARY_SUFFIX}")
+-else()
+-    set(LIBLOOT_STATIC_LIBRARY "${SOURCE_DIR}/${CMAKE_STATIC_LIBRARY_PREFIX}loot${CMAKE_STATIC_LIBRARY_SUFFIX}")
+-endif()
+-set(LIBLOOT_SHARED_LIBRARY "${SOURCE_DIR}/${CMAKE_SHARED_LIBRARY_PREFIX}loot${CMAKE_SHARED_LIBRARY_SUFFIX}")
+-
+-if(CMAKE_SYSTEM_NAME STREQUAL "Windows" AND CMAKE_HOST_SYSTEM_NAME STREQUAL "Windows")
+-    set(ZLIB_LIB_NAME "zlibstatic$<$<CONFIG:Debug>:d>${CMAKE_STATIC_LIBRARY_SUFFIX}")
+-elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
+-    set(ZLIB_LIB_NAME "${CMAKE_STATIC_LIBRARY_PREFIX}zlibstatic$<$<CONFIG:Debug>:d>${CMAKE_STATIC_LIBRARY_SUFFIX}")
+-else()
+-    set(ZLIB_LIB_NAME "${CMAKE_STATIC_LIBRARY_PREFIX}z${CMAKE_STATIC_LIBRARY_SUFFIX}")
+-endif()
+-
+-ExternalProject_Add(zlib
+-    PREFIX "external"
+-    URL "https://github.com/madler/zlib/archive/refs/tags/v1.3.tar.gz"
+-    URL_HASH "SHA256=b5b06d60ce49c8ba700e0ba517fa07de80b5d4628a037f4be8ad16955be7a7c0"
+-    CMAKE_ARGS
+-        -DCMAKE_TOOLCHAIN_FILE=${CMAKE_TOOLCHAIN_FILE}
+-    INSTALL_COMMAND ""
+-    BUILD_IN_SOURCE TRUE)
+-ExternalProject_Get_Property(zlib SOURCE_DIR BINARY_DIR)
+-set(ZLIB_ROOT ${SOURCE_DIR})
+-set(ZLIB_LIBRARY
+-    "${BINARY_DIR}/${CMAKE_CFG_INTDIR}/${ZLIB_LIB_NAME}")
+-
+ ExternalProject_Add(minizip-ng
+     PREFIX "external"
+     URL "https://github.com/zlib-ng/minizip-ng/archive/refs/tags/4.0.1.tar.gz"
+@@ -134,8 +87,7 @@ ExternalProject_Add(minizip-ng
+         -DZLIB_ROOT=${ZLIB_ROOT}
+         -DZLIB_LIBRARY=${ZLIB_LIBRARY}
+         -DCMAKE_TOOLCHAIN_FILE=${CMAKE_TOOLCHAIN_FILE}
+-    INSTALL_COMMAND ""
+-    DEPENDS zlib)
++    INSTALL_COMMAND "")
+ ExternalProject_Get_Property(minizip-ng SOURCE_DIR BINARY_DIR)
+ set(MINIZIP_NG_INCLUDE_DIRS "${SOURCE_DIR}")
+ set(MINIZIP_NG_LIBRARIES
+@@ -150,13 +102,6 @@ ExternalProject_Add(testing-plugins
+     BUILD_COMMAND ""
+     INSTALL_COMMAND "")
+ 
+-FetchContent_Declare(
+-    tomlplusplus
+-    URL "https://github.com/marzer/tomlplusplus/archive/v3.3.0.tar.gz"
+-    URL_HASH "SHA256=fc1a5eb410f3c67e90e5ad1264a1386d020067cfb01b633cc8c0441789aa6cf2"
+-)
+-FetchContent_MakeAvailable(tomlplusplus)
+-
+ ExternalProject_Add(spdlog
+     PREFIX "external"
+     URL "https://github.com/gabime/spdlog/archive/v1.12.0.tar.gz"
+@@ -484,14 +429,14 @@ endif()
+ 
+ # Build Qt application.
+ add_executable(LOOT ${LOOT_ALL_SOURCES})
+-add_dependencies(LOOT libloot minizip-ng spdlog ValveFileVDF OGDF)
++add_dependencies(LOOT ValveFileVDF)
+ target_link_libraries(LOOT PRIVATE
+     Qt::Widgets Qt::Network Boost::locale ${MINIZIP_NG_LIBRARIES} ${OGDF_LIBRARIES})
+ 
+ # Build application tests.
+ add_executable(loot_gui_tests ${LOOT_GUI_TESTS_ALL_SOURCES})
+ add_dependencies(loot_gui_tests
+-    libloot minizip-ng spdlog ValveFileVDF GTest testing-plugins)
++    ValveFileVDF GTest testing-plugins)
+ target_link_libraries(loot_gui_tests PRIVATE
+     Qt::Widgets Qt::Network Qt::Test Boost::locale ${MINIZIP_NG_LIBRARIES} ${GTEST_LIBRARIES})
+ 
