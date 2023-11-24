From: "Jake Arkinstall" <65358059+jake-arkinstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] qcustomplot: init at 2.1.1
Date: Fri, 24 Nov 2023 17:42:24 +0000
Message-ID: <269686.patch.2800d2f67154@nixpkgs.nixlore.dev>
In-Reply-To: <269686@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686/commits/2800d2f67154352811d363c336df886b499d33e3
X-GitHub-Login: jake-arkinstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a plotting library used by various Qt applications, and is
available in debian. Debian's implementation includes a patch file
that adds cmake files to qcustomplot, allowing it to be built easily.
I have adopted that patch in this commit, and referenced the Debian
source as appropriate.

My own motivation for requiring it in nixpkgs is that I require it
for wfview in a following commit.
---
 .../graphics/qcustomplot/add-cmake.patch      | 146 ++++++++++++++++++
 .../graphics/qcustomplot/default.nix          |  34 ++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 182 insertions(+)
 create mode 100644 pkgs/applications/graphics/qcustomplot/add-cmake.patch
 create mode 100644 pkgs/applications/graphics/qcustomplot/default.nix

diff --git a/pkgs/applications/graphics/qcustomplot/add-cmake.patch b/pkgs/applications/graphics/qcustomplot/add-cmake.patch
new file mode 100644
index 000000000000..90298542ff4f
--- /dev/null
+++ b/pkgs/applications/graphics/qcustomplot/add-cmake.patch
@@ -0,0 +1,146 @@
+Borrowed with love from Debian: https://salsa.debian.org/science-team/qcustomplot/-/blob/master/debian/patches/01_add_CMake_config_material.patch
+--- /dev/null
++++ b/CMakeLists.txt
+@@ -0,0 +1,134 @@
++cmake_minimum_required(VERSION 3.18.4)
++
++SET(QCustomPlot_MAJOR_VERSION "2")
++SET(QCustomPlot_MINOR_VERSION "1")
++SET(QCustomPlot_PATCH_VERSION "0")
++
++set(QCustomPlot_VERSION "${QCustomPlot_MAJOR_VERSION}.${QCustomPlot_MINOR_VERSION}.${QCustomPlot_PATCH_VERSION}")
++set(QCustomPlot_SOVERSION "${QCustomPlot_MAJOR_VERSION}.${QCustomPlot_MINOR_VERSION}")
++
++PROJECT(QCustomPlot LANGUAGES CXX VERSION ${QCustomPlot_VERSION})
++
++set(CMAKE_MODULE_PATH ${CMAKE_MODULE_PATH} ${CMAKE_CURRENT_SOURCE_DIR}/cmake)
++
++include(GNUInstallDirs)
++include(FeatureSummary)
++
++#-----------------------------------------------------------#
++# Dependencies
++#-----------------------------------------------------------#
++
++set(REQUIRED_QT_COMPONENTS Core Widgets PrintSupport)
++
++set(MIN_REQUIRED_QT5_VERSION "5.12")
++set(MIN_REQUIRED_QT6_VERSION "6.2.0")
++
++if (NOT USE_QT_VERSION)
++  # FIXME: find_package(QT NAMES Qt6 Qt5 ...) seems to prefer Qt5 on my system
++  find_package(Qt6 ${MIN_REQUIRED_QT6_VERSION} COMPONENTS ${REQUIRED_QT_COMPONENTS} REQUIRED)
++  if (NOT Qt6_FOUND)
++    find_package(Qt5 ${MIN_REQUIRED_QT5_VERSION} COMPONENTS ${REQUIRED_QT_COMPONENTS} REQUIRED)
++    set(QT_VERSION_MAJOR 5)
++  else()
++    set(QT_VERSION_MAJOR 6)
++  endif()
++else()
++  find_package(Qt${USE_QT_VERSION} ${MIN_REQUIRED_QT${USE_QT_VERSION}_VERSION}
++    COMPONENTS ${REQUIRED_QT_COMPONENTS} REQUIRED)
++  set(QT_VERSION_MAJOR ${USE_QT_VERSION})
++endif()
++
++# Determine the names of the output library depending on the version of Qt:
++
++if(${QT_VERSION_MAJOR} EQUAL "5")
++
++  message("The Qt version to build against is 5")
++
++  set(LIB_NAME QCustomPlot)
++  set(CMAKE_CONFIG_FILE_NAME ${LIB_NAME}Config.cmake)
++  set(CMAKE_CONFIG_LIB_NAMES QCustomPlot libQCustomPlot)
++
++endif()
++
++if(${QT_VERSION_MAJOR} EQUAL "6")
++
++  message("The Qt version to build against is 6")
++
++  set(LIB_NAME QCustomPlotQt6)
++  set(CMAKE_CONFIG_FILE_NAME ${LIB_NAME}Config.cmake)
++  set(CMAKE_CONFIG_LIB_NAMES QCustomPlotQt6 libQCustomPlotQt6)
++
++endif()
++
++#-----------------------------------------------------------#
++# Definitions
++#-----------------------------------------------------------#
++
++set(QCUSTOMPLOT_TARGET_PREFIX "${LIB_NAME}")
++set(QCUSTOMPLOT_INSTALL_INCLUDEDIR "${CMAKE_INSTALL_INCLUDEDIR}/${LIB_NAME}")
++
++#-----------------------------------------------------------#
++# Compiler Settings
++#-----------------------------------------------------------#
++
++#set(CMAKE_CXX_STANDARD 17)
++
++set(CMAKE_AUTOMOC ON)
++set(CMAKE_AUTORCC ON)
++set(CMAKE_AUTOUIC ON)
++
++# Only enable strict warnings in debug mode
++set(CMAKE_CXX_FLAGS_DEBUG "${CMAKE_CXX_FLAGS_DEBUG} -Wall -Wextra -Werror -pedantic")
++
++# As per the author of the library, we should export the symbols under
++# MS-Windows.
++add_definitions(-DQCUSTOMPLOT_COMPILE_LIBRARY)
++
++#-----------------------------------------------------------#
++# Sources
++#-----------------------------------------------------------#
++
++add_library(${LIB_NAME} SHARED qcustomplot.cpp)
++
++set_target_properties(${LIB_NAME} PROPERTIES
++  VERSION ${QCustomPlot_VERSION}
++  SOVERSION ${QCustomPlot_SOVERSION})
++
++target_link_libraries(${LIB_NAME}
++  Qt${QT_VERSION_MAJOR}::Widgets
++  Qt${QT_VERSION_MAJOR}::PrintSupport)
++
++#-----------------------------------------------------------#
++# Installation
++#-----------------------------------------------------------#
++
++install(TARGETS ${LIB_NAME}
++  EXPORT ${LIB_NAME}Targets
++  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
++  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
++  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
++  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
++
++install(FILES qcustomplot.h DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}")
++
++install(EXPORT ${LIB_NAME}Targets
++  FILE ${LIB_NAME}Targets.cmake
++  NAMESPACE ${LIB_NAME}::
++  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${LIB_NAME})
++
++include(CMakePackageConfigHelpers)
++
++configure_package_config_file(${CMAKE_CURRENT_SOURCE_DIR}/cmake/Config.cmake.in
++  "${CMAKE_CURRENT_BINARY_DIR}/${LIB_NAME}Config.cmake"
++  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${LIB_NAME})
++
++install(FILES
++  "${CMAKE_CURRENT_BINARY_DIR}/${LIB_NAME}Config.cmake"
++  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/${LIB_NAME})
++
++#-----------------------------------------------------------#
++# Summary
++#-----------------------------------------------------------#
++
++feature_summary(FATAL_ON_MISSING_REQUIRED_PACKAGES WHAT ALL)
++
+--- /dev/null
++++ b/cmake/Config.cmake.in
+@@ -0,0 +1,5 @@
++@PACKAGE_INIT@
++
++include("${CMAKE_CURRENT_LIST_DIR}/@LIB_NAME@Targets.cmake")
++
++check_required_components(@LIB_NAME@)
diff --git a/pkgs/applications/graphics/qcustomplot/default.nix b/pkgs/applications/graphics/qcustomplot/default.nix
new file mode 100644
index 000000000000..9e8052ed64a1
--- /dev/null
+++ b/pkgs/applications/graphics/qcustomplot/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, lib, fetchurl, qt5, gcc, cmake, pkg-config }:
+stdenv.mkDerivation {
+  pname = "qcustomplot";
+  version = "2.1.1";
+  src = fetchurl {
+    url = "https://www.qcustomplot.com/release/2.1.1/QCustomPlot-source.tar.gz";
+    sha256 = "sha256:Xi0i3sd5248B81fL2yXlT7z5ca2u516ujXrSRESHGC8=";
+  };
+  patches = [ ./add-cmake.patch ];
+  cmakeFlags = [ "-DUSE_QT_VERSION=5" ];
+  nativeBuildInputs = [ gcc cmake pkg-config ];
+  dontWrapQtApps = true;
+  buildInputs = [ qt5.qtbase ];
+  meta = with lib; {
+    homepage = "https://qtcustomplot.com/";
+    description = "A Qt C++ widget for plotting and data visualization";
+    license = licenses.gpl3;
+
+    longDescription = ''
+      QCustomPlot is a Qt C++ widget for plotting and data visualization.
+      It has no further dependencies and is well documented. This plotting
+      library focuses on making good looking, publication quality 2D plots,
+      graphs and charts, as well as offering high performance for realtime
+      visualization applications. QCustomPlot can export to various formats
+      such as vectorized PDF files and rasterized images like PNG, JPG and BMP.
+      QCustomPlot is the solution for displaying of realtime data inside the
+      application as well as producing high quality plots for other media.
+    '';
+
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ jake-arkinstall ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2cb19b593a0a..12bc8a304d4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34896,6 +34896,8 @@ with pkgs;
   qcad = libsForQt5.callPackage ../applications/misc/qcad { };
 
   qcomicbook = libsForQt5.callPackage ../applications/graphics/qcomicbook { };
+  
+  qcustomplot = callPackage ../applications/graphics/qcustomplot { };
 
   qelectrotech = libsForQt5.callPackage ../applications/misc/qelectrotech { };
 
