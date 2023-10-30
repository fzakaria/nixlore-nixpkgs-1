From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jasp-desktop: init at 0.18.1
Date: Mon, 30 Oct 2023 14:22:13 +0000
Message-ID: <264366.patch.9d5a4a4375f5@nixpkgs.nixlore.dev>
In-Reply-To: <264366@nixpkgs.nixlore.dev>
References: <264366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264366/commits/9d5a4a4375f5d6fd6662c03b4173055eb29ece00
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/jasp-desktop/default.nix     | 105 ++++++++++++++++++
 .../math/jasp-desktop/no-static-boost.patch   |  95 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 202 insertions(+)
 create mode 100644 pkgs/applications/science/math/jasp-desktop/default.nix
 create mode 100644 pkgs/applications/science/math/jasp-desktop/no-static-boost.patch

diff --git a/pkgs/applications/science/math/jasp-desktop/default.nix b/pkgs/applications/science/math/jasp-desktop/default.nix
new file mode 100644
index 000000000000..9b694881ec2c
--- /dev/null
+++ b/pkgs/applications/science/math/jasp-desktop/default.nix
@@ -0,0 +1,105 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, copyDesktopItems
+, glew
+, libffi
+, wrapQtAppsHook
+, qtbase
+, qtmultimedia
+, libzip
+, makeDesktopItem
+, makeWrapper
+, pkg-config
+, python3
+, snappy
+, vulkan-loader
+, wayland
+, boost179
+, jsoncpp
+, libarchive
+, openssl
+, zlib
+, bison
+, flex
+, gfortran
+, qtwebengine
+, qt5compat
+, readstat
+, rWrapper
+, substituteAll
+, rPackages
+, jags
+, qtcreator
+}:
+
+let
+  R = rWrapper.override { packages = with rPackages; [ renv RInside ]; };
+in
+stdenv.mkDerivation rec {
+  pname = "jasp-desktop";
+  version = "0.18.1";
+
+  src = fetchFromGitHub {
+    owner = "jasp-stats";
+    repo = "jasp-desktop";
+    rev = "v${version}";
+    hash = "sha256-1m0URudMF50pnR7xYuu/d5817ouybaNLTG/h2d1J7rY=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./no-static-boost.patch;
+      r_include = "${R}/lib/R/include";
+    })
+  ];
+
+  R_HOME = "${R}";
+
+  nativeBuildInputs = [
+    cmake
+    qtcreator
+    copyDesktopItems
+    makeWrapper
+    pkg-config
+    wrapQtAppsHook
+    gfortran
+  ];
+
+  buildInputs = [
+    boost179
+    jsoncpp
+    libarchive
+    openssl
+    readstat
+    R
+    jags
+    zlib
+    bison
+    flex
+    qtbase
+    qtmultimedia
+    qtwebengine
+    qt5compat
+  ];
+
+  cmakeFlags = [
+    "-DLINUX_LOCAL_BUILD=OFF"
+    "-DAPPLE=OFF"
+    "-DWIN32=OFF"
+    "-DRENV_PATH=${rPackages.renv}/library/renv"
+    "-DRINSIDE_PATH=${rPackages.RInside}/library/RInside"
+    "-Djags_HOME=${jags}"
+  ];
+
+  GITHUB_PAT = "xxx";
+
+  meta = {
+    homepage = "https://jasp-stats.org/";
+    description = "Statistical package for both Bayesian and Frequentist statistical methods";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.fliegendewurst ];
+    platforms = lib.platforms.linux; # TODO: package for darwin
+  };
+}
diff --git a/pkgs/applications/science/math/jasp-desktop/no-static-boost.patch b/pkgs/applications/science/math/jasp-desktop/no-static-boost.patch
new file mode 100644
index 000000000000..d503560111b7
--- /dev/null
+++ b/pkgs/applications/science/math/jasp-desktop/no-static-boost.patch
@@ -0,0 +1,95 @@
+diff --git a/Tools/CMake/Libraries.cmake b/Tools/CMake/Libraries.cmake
+index 5382ca6..3bdb0bc 100644
+--- a/Tools/CMake/Libraries.cmake
++++ b/Tools/CMake/Libraries.cmake
+@@ -41,6 +41,7 @@ endif()
+ find_package(ZLIB 1.2 REQUIRED)
+ find_package(Iconv 1.16 REQUIRED)
+ find_package(SQLite3 3.37.0 REQUIRED)
++find_library(LIB_READSTAT NAMES libreadstat.so)
+ 
+ #if(USE_CONAN)
+ #  find_package(jsoncpp 1.9 REQUIRED)
+@@ -67,7 +68,7 @@ if((NOT LibArchive_FOUND) AND (NOT WIN32))
+   endif()
+ endif()
+ 
+-set(Boost_USE_STATIC_LIBS ON)
++add_definitions(-DBOOST_LOG_DYN_LINK)
+ find_package(
+   Boost 1.78 REQUIRED
+   COMPONENTS filesystem
+@@ -174,29 +175,6 @@ if(LINUX)
+     message(FATAL_ERROR "librt is required for building libCommon on Linux")
+   endif()
+ 
+-  if(FLATPAK_USED)
+-    set(LIBREADSTAT_INCLUDE_DIRS /app/include)
+-    set(LIBREADSTAT_LIBRARY_DIRS /app/lib)
+-  else()
+-    set(LIBREADSTAT_INCLUDE_DIRS /usr/local/include /usr/include)
+-    set(LIBREADSTAT_LIBRARY_DIRS /usr/local/lib /usr/lib)
+-  endif()
+-
+-  message(CHECK_START "Looking for libreadstat.so")
+-  find_file(LIBREADSTAT_LIBRARIES libreadstat.so
+-            HINTS ${LIBREADSTAT_LIBRARY_DIRS} REQUIRED)
+-
+-  if(EXISTS ${LIBREADSTAT_LIBRARIES})
+-    message(CHECK_PASS "found")
+-    message(STATUS "  ${LIBREADSTAT_LIBRARIES}")
+-  else()
+-    message(CHECK_FAIL "not found")
+-    message(
+-      FATAL_ERROR
+-        "ReadStat is required for building on Windows, please follow the build instruction before you continue."
+-    )
+-  endif()
+-
+   find_package(PkgConfig)
+   #pkg_check_modules(_PKGCONFIG_LIB_JSONCPP REQUIRED jsoncpp>=1.9)
+ 
+diff --git a/Tools/CMake/R.cmake b/Tools/CMake/R.cmake
+index 4f1db3d..43e4dbb 100644
+--- a/Tools/CMake/R.cmake
++++ b/Tools/CMake/R.cmake
+@@ -582,8 +582,8 @@ elseif(WIN32)
+   set(R_EXECUTABLE "${R_HOME_PATH}/bin/R")
+   set(R_INCLUDE_PATH "${R_HOME_PATH}/include")
+   set(RCPP_PATH "${R_LIBRARY_PATH}/Rcpp")
+-  set(RINSIDE_PATH "${R_LIBRARY_PATH}/RInside")
+-  set(RENV_PATH "${R_LIBRARY_PATH}/renv")
++  #set(RINSIDE_PATH "${R_LIBRARY_PATH}/RInside")
++  #set(RENV_PATH "${R_LIBRARY_PATH}/renv")
+   
+ 
+   # This will be added to the install.packages calls
+@@ -778,8 +778,6 @@ elseif(LINUX)
+   set(R_EXECUTABLE "${R_HOME_PATH}/bin/R")
+   set(RSCRIPT_EXECUTABLE "${R_HOME_PATH}/bin/Rscript")
+   set(RCPP_PATH "${R_LIBRARY_PATH}/Rcpp")
+-  set(RINSIDE_PATH "${R_LIBRARY_PATH}/RInside")
+-  set(RENV_PATH "${R_LIBRARY_PATH}/renv")
+ 
+   set(USE_LOCAL_R_LIBS_PATH ", lib='${R_LIBRARY_PATH}'")
+ 
+@@ -794,7 +792,7 @@ elseif(LINUX)
+       find_file(
+         _R_H
+         NAMES R.h
+-        PATHS /usr/include /usr/include/R /usr/share/R/include)
++        PATHS @r_include@)
+       if(_R_H)
+         get_filename_component(R_INCLUDE_PATH ${_R_H} DIRECTORY)
+         message(CHECK_PASS "found")
+@@ -817,8 +815,8 @@ elseif(LINUX)
+   message(CHECK_START "Checking for 'libR'")
+   find_library(
+     _LIB_R
+-    NAMES R
+-    PATHS ${R_HOME_PATH}/lib
++    NAMES libR.so
++    PATHS ${R_HOME_PATH}/lib/R/lib
+     NO_DEFAULT_PATH NO_CACHE REQUIRED)
+ 
+   if(_LIB_R)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b0150c6bca6d..b4ef6e8255a2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42091,4 +42091,6 @@ with pkgs;
   code-maat = callPackage ../development/tools/code-maat {};
 
   mdhtml = callPackage ../tools/text/mdhtml { };
+
+  jasp-desktop = qt6Packages.callPackage ../applications/science/math/jasp-desktop { };
 }
