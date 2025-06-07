From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mapnik: migrate to by-name
Date: Sat, 07 Jun 2025 17:46:44 +0000
Message-ID: <414803.patch.04ee58b6174f@nixpkgs.nixlore.dev>
In-Reply-To: <414803@nixpkgs.nixlore.dev>
References: <414803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414803/commits/04ee58b6174f62c6e7e32edee41450af98333e5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapnik/cmake-harfbuzz.patch   |  26 ++++
 .../mapnik/export-pkg-config-full-paths.patch |  26 ++++
 pkgs/by-name/ma/mapnik/package.nix            | 138 ++++++++++++++++++
 .../ma/mapnik/use-sparsehash-package.patch    |  19 +++
 .../libraries/mapnik/cmake-harfbuzz.patch     |  26 ----
 pkgs/development/libraries/mapnik/default.nix | 138 ------------------
 .../mapnik/export-pkg-config-full-paths.patch |  26 ----
 .../mapnik/use-sparsehash-package.patch       |  19 ---
 pkgs/top-level/all-packages.nix               |   6 -
 9 files changed, 209 insertions(+), 215 deletions(-)
 create mode 100644 pkgs/by-name/ma/mapnik/cmake-harfbuzz.patch
 create mode 100644 pkgs/by-name/ma/mapnik/export-pkg-config-full-paths.patch
 create mode 100644 pkgs/by-name/ma/mapnik/package.nix
 create mode 100644 pkgs/by-name/ma/mapnik/use-sparsehash-package.patch
 delete mode 100644 pkgs/development/libraries/mapnik/cmake-harfbuzz.patch
 delete mode 100644 pkgs/development/libraries/mapnik/default.nix
 delete mode 100644 pkgs/development/libraries/mapnik/export-pkg-config-full-paths.patch
 delete mode 100644 pkgs/development/libraries/mapnik/use-sparsehash-package.patch

diff --git a/pkgs/by-name/ma/mapnik/cmake-harfbuzz.patch b/pkgs/by-name/ma/mapnik/cmake-harfbuzz.patch
new file mode 100644
index 000000000000..aa08f351aa69
--- /dev/null
+++ b/pkgs/by-name/ma/mapnik/cmake-harfbuzz.patch
@@ -0,0 +1,26 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ffb86d4ac..1775b986f 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -177,19 +177,8 @@ endif()
+ 
+ mapnik_find_package(Freetype REQUIRED)
+ 
+-# try to find harfbuzz with the native configuration and fallback to our "own" FindHarfBuzz
+-mapnik_find_package(harfbuzz CONFIG QUIET)
+-if(harfbuzz_FOUND)
+-    message(STATUS "Found harfbuzz native cmake")
+-    list(APPEND MAPNIK_OPTIONAL_LIBS harfbuzz::harfbuzz)
+-else()
+-    # Use pkg-config when harfbuzz is not found.
+-    # It might be possible that in future version harfbuzz could only be found via pkg-config.
+-    # harfbuzz related discussion: https://github.com/harfbuzz/harfbuzz/issues/2653
+-    message(STATUS "harfbuzz not found via cmake. Searching via pkg-config...")
+-    mapnik_pkg_check_modules(harfbuzz REQUIRED IMPORTED_TARGET harfbuzz>=${HARFBUZZ_MIN_VERSION})
+-    list(APPEND MAPNIK_OPTIONAL_LIBS PkgConfig::harfbuzz)
+-endif()
++pkg_check_modules(harfbuzz REQUIRED IMPORTED_TARGET harfbuzz)
++list(APPEND MAPNIK_OPTIONAL_LIBS PkgConfig::harfbuzz)
+ 
+ if(USE_EXTERNAL_MAPBOX_GEOMETRY)
+     # this is used to provide a way to specify include dirs with CACHE VARIABLES
diff --git a/pkgs/by-name/ma/mapnik/export-pkg-config-full-paths.patch b/pkgs/by-name/ma/mapnik/export-pkg-config-full-paths.patch
new file mode 100644
index 000000000000..8da5dcd5b474
--- /dev/null
+++ b/pkgs/by-name/ma/mapnik/export-pkg-config-full-paths.patch
@@ -0,0 +1,26 @@
+diff --git a/cmake/MapnikExportPkgConfig.cmake b/cmake/MapnikExportPkgConfig.cmake
+index f12ed57f1..548e1e6e9 100644
+--- a/cmake/MapnikExportPkgConfig.cmake
++++ b/cmake/MapnikExportPkgConfig.cmake
+@@ -3,7 +3,7 @@ function(create_pkg_config_file _target _lib_name _description)
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+ includedir=${prefix}/include
+-libdir=${exec_prefix}/@MAPNIK_LIB_DIR@
++libdir=${exec_prefix}@MAPNIK_LIB_DIR@
+ 
+ Name: @_lib_name@
+ Description: @_description@
+@@ -64,9 +64,9 @@ function(create_pkg_config_file_mapnik _lib_name _description)
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+ includedir=${prefix}/include
+-libdir=${exec_prefix}/@MAPNIK_LIB_DIR@
+-fonts_dir=${prefix}/@FONTS_INSTALL_DIR@
+-plugins_dir=${prefix}/@PLUGINS_INSTALL_DIR@
++libdir=${exec_prefix}@MAPNIK_LIB_DIR@
++fonts_dir=@FONTS_INSTALL_DIR@
++plugins_dir=@PLUGINS_INSTALL_DIR@
+ 
+ Name: @_lib_name@
+ Description: @_description@
diff --git a/pkgs/by-name/ma/mapnik/package.nix b/pkgs/by-name/ma/mapnik/package.nix
new file mode 100644
index 000000000000..79a043b36e98
--- /dev/null
+++ b/pkgs/by-name/ma/mapnik/package.nix
@@ -0,0 +1,138 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  buildPackages,
+  cmake,
+  pkg-config,
+  boost,
+  cairo,
+  freetype,
+  gdal,
+  harfbuzz,
+  icu,
+  libjpeg,
+  libpng,
+  libtiff,
+  libwebp,
+  libxml2,
+  proj,
+  python3,
+  sqlite,
+  zlib,
+  catch2,
+  libpq,
+  protozero,
+  sparsehash,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mapnik";
+  version = "4.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mapnik";
+    repo = "mapnik";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EhRMG0xPOGwcRAMQD2B4z7nVlXQf4HFFfL3oUaUfXBY=";
+    fetchSubmodules = true;
+  };
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail '$PYTHON scons/scons.py' ${buildPackages.scons}/bin/scons
+    rm -r scons
+    # Remove bundled 'sparsehash' directory in favor of 'sparsehash' package
+    rm -r deps/mapnik/sparsehash
+    # Remove bundled 'protozero' directory in favor of 'protozero' package
+    rm -r deps/mapbox/protozero
+  '';
+
+  # a distinct dev output makes python-mapnik fail
+  outputs = [ "out" ];
+
+  patches = [
+    # The lib/cmake/harfbuzz/harfbuzz-config.cmake file in harfbuzz.dev is faulty,
+    # as it provides the wrong libdir. The workaround is to just rely on
+    # pkg-config to locate harfbuzz shared object files.
+    # Upstream HarfBuzz wants to drop CMake support anyway.
+    # See discussion: https://github.com/mapnik/mapnik/issues/4265
+    ./cmake-harfbuzz.patch
+    # Account for full paths when generating libmapnik.pc
+    ./export-pkg-config-full-paths.patch
+    # Use 'sparsehash' package.
+    ./use-sparsehash-package.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    cairo
+    freetype
+    gdal
+    (harfbuzz.override { withIcu = true; })
+    icu
+    libjpeg
+    libpng
+    libtiff
+    libwebp
+    proj
+    python3
+    sqlite
+    zlib
+    libxml2
+    libpq
+    protozero
+    sparsehash
+  ];
+
+  cmakeFlags = [
+    # Save time by not building some development-related code.
+    (lib.cmakeBool "BUILD_BENCHMARK" false)
+    (lib.cmakeBool "BUILD_DEMO_CPP" false)
+    ## Would require QT otherwise.
+    (lib.cmakeBool "BUILD_DEMO_VIEWER" false)
+    # Use 'protozero' package.
+    (lib.cmakeBool "USE_EXTERNAL_MAPBOX_PROTOZERO" true)
+    # macOS builds fail when using memory mapped file cache.
+    (lib.cmakeBool "USE_MEMORY_MAPPED_FILE" (!stdenv.hostPlatform.isDarwin))
+    # don't try to download sources for catch2, use our own
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CATCH2" "${catch2.src}")
+  ];
+
+  doCheck = true;
+
+  # mapnik-config is currently not build with CMake. So we use the SCons for
+  # this one. We can't add SCons to nativeBuildInputs though, as stdenv would
+  # then try to build everything with scons. C++17 is the minimum supported
+  # C++ version.
+  preBuild = ''
+    cd ..
+    env CXX_STD=17 ${buildPackages.scons}/bin/scons utils/mapnik-config
+    cd build
+  '';
+
+  preInstall = ''
+    install -Dm755 ../utils/mapnik-config/mapnik-config -t $out/bin
+  '';
+
+  meta = {
+    description = "Open source toolkit for developing mapping applications";
+    homepage = "https://mapnik.org";
+    changelog = "https://github.com/mapnik/mapnik/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    maintainers = with lib.maintainers; [
+      hrdinka
+      hummeltech
+    ];
+    teams = [ lib.teams.geospatial ];
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ma/mapnik/use-sparsehash-package.patch b/pkgs/by-name/ma/mapnik/use-sparsehash-package.patch
new file mode 100644
index 000000000000..3bb5d3e996cf
--- /dev/null
+++ b/pkgs/by-name/ma/mapnik/use-sparsehash-package.patch
@@ -0,0 +1,19 @@
+commit c1cea9e10ffec54d0f675478e541ee4a6e87f653
+Author: Tom Hughes <tom@compton.nu>
+Date:   Wed Jun 5 18:45:57 2013 +0100
+
+    Use system sparsehash
+
+diff --git a/include/mapnik/palette.hpp b/include/mapnik/palette.hpp
+index 5f96272..44d06aa 100644
+--- a/include/mapnik/palette.hpp
++++ b/include/mapnik/palette.hpp
+@@ -33,7 +33,7 @@
+ #pragma GCC diagnostic push
+ #include <mapnik/warning_ignore.hpp>
+ #ifdef USE_DENSE_HASH_MAP
+-#include <mapnik/sparsehash/dense_hash_map>
++#include <google/dense_hash_map>
+ using rgba_hash_table = google::dense_hash_map<unsigned int, unsigned char>;
+ #else
+ #include <unordered_map>
diff --git a/pkgs/development/libraries/mapnik/cmake-harfbuzz.patch b/pkgs/development/libraries/mapnik/cmake-harfbuzz.patch
deleted file mode 100644
index aa08f351aa69..000000000000
--- a/pkgs/development/libraries/mapnik/cmake-harfbuzz.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ffb86d4ac..1775b986f 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -177,19 +177,8 @@ endif()
- 
- mapnik_find_package(Freetype REQUIRED)
- 
--# try to find harfbuzz with the native configuration and fallback to our "own" FindHarfBuzz
--mapnik_find_package(harfbuzz CONFIG QUIET)
--if(harfbuzz_FOUND)
--    message(STATUS "Found harfbuzz native cmake")
--    list(APPEND MAPNIK_OPTIONAL_LIBS harfbuzz::harfbuzz)
--else()
--    # Use pkg-config when harfbuzz is not found.
--    # It might be possible that in future version harfbuzz could only be found via pkg-config.
--    # harfbuzz related discussion: https://github.com/harfbuzz/harfbuzz/issues/2653
--    message(STATUS "harfbuzz not found via cmake. Searching via pkg-config...")
--    mapnik_pkg_check_modules(harfbuzz REQUIRED IMPORTED_TARGET harfbuzz>=${HARFBUZZ_MIN_VERSION})
--    list(APPEND MAPNIK_OPTIONAL_LIBS PkgConfig::harfbuzz)
--endif()
-+pkg_check_modules(harfbuzz REQUIRED IMPORTED_TARGET harfbuzz)
-+list(APPEND MAPNIK_OPTIONAL_LIBS PkgConfig::harfbuzz)
- 
- if(USE_EXTERNAL_MAPBOX_GEOMETRY)
-     # this is used to provide a way to specify include dirs with CACHE VARIABLES
diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
deleted file mode 100644
index f6e1270402f3..000000000000
--- a/pkgs/development/libraries/mapnik/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  buildPackages,
-  cmake,
-  pkg-config,
-  boost,
-  cairo,
-  freetype,
-  gdal,
-  harfbuzz,
-  icu,
-  libjpeg,
-  libpng,
-  libtiff,
-  libwebp,
-  libxml2,
-  proj,
-  python3,
-  sqlite,
-  zlib,
-  catch2,
-  libpq,
-  protozero,
-  sparsehash,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mapnik";
-  version = "4.1.0";
-
-  src = fetchFromGitHub {
-    owner = "mapnik";
-    repo = "mapnik";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-EhRMG0xPOGwcRAMQD2B4z7nVlXQf4HFFfL3oUaUfXBY=";
-    fetchSubmodules = true;
-  };
-
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  postPatch = ''
-    substituteInPlace configure \
-      --replace-fail '$PYTHON scons/scons.py' ${buildPackages.scons}/bin/scons
-    rm -r scons
-    # Remove bundled 'sparsehash' directory in favor of 'sparsehash' package
-    rm -r deps/mapnik/sparsehash
-    # Remove bundled 'protozero' directory in favor of 'protozero' package
-    rm -r deps/mapbox/protozero
-  '';
-
-  # a distinct dev output makes python-mapnik fail
-  outputs = [ "out" ];
-
-  patches = [
-    # The lib/cmake/harfbuzz/harfbuzz-config.cmake file in harfbuzz.dev is faulty,
-    # as it provides the wrong libdir. The workaround is to just rely on
-    # pkg-config to locate harfbuzz shared object files.
-    # Upstream HarfBuzz wants to drop CMake support anyway.
-    # See discussion: https://github.com/mapnik/mapnik/issues/4265
-    ./cmake-harfbuzz.patch
-    # Account for full paths when generating libmapnik.pc
-    ./export-pkg-config-full-paths.patch
-    # Use 'sparsehash' package.
-    ./use-sparsehash-package.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost
-    cairo
-    freetype
-    gdal
-    harfbuzz
-    icu
-    libjpeg
-    libpng
-    libtiff
-    libwebp
-    proj
-    python3
-    sqlite
-    zlib
-    libxml2
-    libpq
-    protozero
-    sparsehash
-  ];
-
-  cmakeFlags = [
-    # Save time by not building some development-related code.
-    (lib.cmakeBool "BUILD_BENCHMARK" false)
-    (lib.cmakeBool "BUILD_DEMO_CPP" false)
-    ## Would require QT otherwise.
-    (lib.cmakeBool "BUILD_DEMO_VIEWER" false)
-    # Use 'protozero' package.
-    (lib.cmakeBool "USE_EXTERNAL_MAPBOX_PROTOZERO" true)
-    # macOS builds fail when using memory mapped file cache.
-    (lib.cmakeBool "USE_MEMORY_MAPPED_FILE" (!stdenv.hostPlatform.isDarwin))
-    # don't try to download sources for catch2, use our own
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_CATCH2" "${catch2.src}")
-  ];
-
-  doCheck = true;
-
-  # mapnik-config is currently not build with CMake. So we use the SCons for
-  # this one. We can't add SCons to nativeBuildInputs though, as stdenv would
-  # then try to build everything with scons. C++17 is the minimum supported
-  # C++ version.
-  preBuild = ''
-    cd ..
-    env CXX_STD=17 ${buildPackages.scons}/bin/scons utils/mapnik-config
-    cd build
-  '';
-
-  preInstall = ''
-    install -Dm755 ../utils/mapnik-config/mapnik-config -t $out/bin
-  '';
-
-  meta = {
-    description = "Open source toolkit for developing mapping applications";
-    homepage = "https://mapnik.org";
-    changelog = "https://github.com/mapnik/mapnik/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    maintainers = with lib.maintainers; [
-      hrdinka
-      hummeltech
-    ];
-    teams = [ lib.teams.geospatial ];
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/development/libraries/mapnik/export-pkg-config-full-paths.patch b/pkgs/development/libraries/mapnik/export-pkg-config-full-paths.patch
deleted file mode 100644
index 8da5dcd5b474..000000000000
--- a/pkgs/development/libraries/mapnik/export-pkg-config-full-paths.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/cmake/MapnikExportPkgConfig.cmake b/cmake/MapnikExportPkgConfig.cmake
-index f12ed57f1..548e1e6e9 100644
---- a/cmake/MapnikExportPkgConfig.cmake
-+++ b/cmake/MapnikExportPkgConfig.cmake
-@@ -3,7 +3,7 @@ function(create_pkg_config_file _target _lib_name _description)
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
- includedir=${prefix}/include
--libdir=${exec_prefix}/@MAPNIK_LIB_DIR@
-+libdir=${exec_prefix}@MAPNIK_LIB_DIR@
- 
- Name: @_lib_name@
- Description: @_description@
-@@ -64,9 +64,9 @@ function(create_pkg_config_file_mapnik _lib_name _description)
- prefix=@CMAKE_INSTALL_PREFIX@
- exec_prefix=${prefix}
- includedir=${prefix}/include
--libdir=${exec_prefix}/@MAPNIK_LIB_DIR@
--fonts_dir=${prefix}/@FONTS_INSTALL_DIR@
--plugins_dir=${prefix}/@PLUGINS_INSTALL_DIR@
-+libdir=${exec_prefix}@MAPNIK_LIB_DIR@
-+fonts_dir=@FONTS_INSTALL_DIR@
-+plugins_dir=@PLUGINS_INSTALL_DIR@
- 
- Name: @_lib_name@
- Description: @_description@
diff --git a/pkgs/development/libraries/mapnik/use-sparsehash-package.patch b/pkgs/development/libraries/mapnik/use-sparsehash-package.patch
deleted file mode 100644
index 3bb5d3e996cf..000000000000
--- a/pkgs/development/libraries/mapnik/use-sparsehash-package.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-commit c1cea9e10ffec54d0f675478e541ee4a6e87f653
-Author: Tom Hughes <tom@compton.nu>
-Date:   Wed Jun 5 18:45:57 2013 +0100
-
-    Use system sparsehash
-
-diff --git a/include/mapnik/palette.hpp b/include/mapnik/palette.hpp
-index 5f96272..44d06aa 100644
---- a/include/mapnik/palette.hpp
-+++ b/include/mapnik/palette.hpp
-@@ -33,7 +33,7 @@
- #pragma GCC diagnostic push
- #include <mapnik/warning_ignore.hpp>
- #ifdef USE_DENSE_HASH_MAP
--#include <mapnik/sparsehash/dense_hash_map>
-+#include <google/dense_hash_map>
- using rgba_hash_table = google::dense_hash_map<unsigned int, unsigned char>;
- #else
- #include <unordered_map>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b20f87db9d05..36cac85f493f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9001,12 +9001,6 @@ with pkgs;
     asciidoc = asciidoc-full;
   };
 
-  mapnik = callPackage ../development/libraries/mapnik {
-    harfbuzz = harfbuzz.override {
-      withIcu = true;
-    };
-  };
-
   matterhorn =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
     (
