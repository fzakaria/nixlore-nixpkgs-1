From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/20] opencv2: fix build with openexr 3
Date: Sat, 06 Jan 2024 03:20:03 +0000
Message-ID: <279061.patch.b8e686a539a3@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061/commits/b8e686a539a32f2b6f97615c0492ff43afb67680
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/default.nix |  7 ++-
 .../libraries/opencv/opencv2-openexr3.patch   | 52 +++++++++++++++++++
 2 files changed, 55 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/libraries/opencv/opencv2-openexr3.patch

diff --git a/pkgs/development/libraries/opencv/default.nix b/pkgs/development/libraries/opencv/default.nix
index 06cc02c47c94..1daa0d7b130a 100644
--- a/pkgs/development/libraries/opencv/default.nix
+++ b/pkgs/development/libraries/opencv/default.nix
@@ -4,7 +4,7 @@
 , enableJPEG ? true, libjpeg
 , enablePNG ? true, libpng
 , enableTIFF ? true, libtiff
-, enableEXR ? (!stdenv.isDarwin), openexr, ilmbase
+, enableEXR ? (!stdenv.isDarwin), openexr
 , enableFfmpeg ? false, ffmpeg
 , enableGStreamer ? false, gst_all_1
 , enableEigen ? true, eigen
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
     [ # Don't include a copy of the CMake status output in the
       # build. This causes a runtime dependency on GCC.
       ./no-build-info.patch
+      ./opencv2-openexr3.patch
     ];
 
   # This prevents cmake from using libraries in impure paths (which causes build failure on non NixOS)
@@ -47,7 +48,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional enableJPEG libjpeg
     ++ lib.optional enablePNG libpng
     ++ lib.optional enableTIFF libtiff
-    ++ lib.optionals enableEXR [ openexr ilmbase ]
+    ++ lib.optionals enableEXR [ openexr ]
     ++ lib.optional enableFfmpeg ffmpeg
     ++ lib.optionals enableGStreamer (with gst_all_1; [ gstreamer gst-plugins-base ])
     ++ lib.optional enableEigen eigen
@@ -56,8 +57,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config unzip ];
 
-  env.NIX_CFLAGS_COMPILE = lib.optionalString enableEXR "-I${ilmbase.dev}/include/OpenEXR";
-
   cmakeFlags = [
     (opencvFlag "TIFF" enableTIFF)
     (opencvFlag "JPEG" enableJPEG)
diff --git a/pkgs/development/libraries/opencv/opencv2-openexr3.patch b/pkgs/development/libraries/opencv/opencv2-openexr3.patch
new file mode 100644
index 000000000000..2a266488c3af
--- /dev/null
+++ b/pkgs/development/libraries/opencv/opencv2-openexr3.patch
@@ -0,0 +1,52 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 90e16c2a57f8..dd184d78a03c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -201,7 +201,7 @@ OCV_OPTION(BUILD_TIFF               "Build libtiff from source"          WIN32 O
+ OCV_OPTION(BUILD_JASPER             "Build libjasper from source"        WIN32 OR ANDROID OR APPLE )
+ OCV_OPTION(BUILD_JPEG               "Build libjpeg from source"          WIN32 OR ANDROID OR APPLE )
+ OCV_OPTION(BUILD_PNG                "Build libpng from source"           WIN32 OR ANDROID OR APPLE )
+-OCV_OPTION(BUILD_OPENEXR            "Build openexr from source"          WIN32 OR ANDROID OR APPLE )
++OCV_OPTION(BUILD_OPENEXR            "Build openexr from source"          OFF )
+ OCV_OPTION(BUILD_TBB                "Download and build TBB from source" ANDROID )
+ 
+ # OpenCV installation options
+diff --git a/cmake/OpenCVFindOpenEXR.cmake b/cmake/OpenCVFindOpenEXR.cmake
+index c0a46806e150..037ea7aa1b30 100644
+--- a/cmake/OpenCVFindOpenEXR.cmake
++++ b/cmake/OpenCVFindOpenEXR.cmake
+@@ -9,6 +9,22 @@
+ # OPENEXR_LIBRARIES = libraries that are needed to use OpenEXR.
+ #
+ 
++if(NOT OPENCV_SKIP_OPENEXR_FIND_PACKAGE)
++  find_package(OpenEXR 3 QUIET)
++  #ocv_cmake_dump_vars(EXR)
++  if(OpenEXR_FOUND)
++    if(TARGET OpenEXR::OpenEXR)  # OpenEXR 3+
++      set(OPENEXR_LIBRARIES OpenEXR::OpenEXR)
++      set(OPENEXR_INCLUDE_PATHS "")
++      set(OPENEXR_VERSION "${OpenEXR_VERSION}")
++      set(OPENEXR_FOUND 1)
++      return()
++    else()
++      message(STATUS "Unsupported find_package(OpenEXR) - missing OpenEXR::OpenEXR target (version ${OpenEXR_VERSION})")
++    endif()
++  endif()
++endif()
++
+ SET(OPENEXR_LIBRARIES "")
+ SET(OPENEXR_LIBSEARCH_SUFFIXES "")
+ file(TO_CMAKE_PATH "$ENV{ProgramFiles}" ProgramFiles_ENV_PATH)
+diff --git a/modules/highgui/src/grfmt_exr.hpp b/modules/highgui/src/grfmt_exr.hpp
+index b9467c6d26f6..5a725011fabe 100644
+--- a/modules/highgui/src/grfmt_exr.hpp
++++ b/modules/highgui/src/grfmt_exr.hpp
+@@ -53,6 +53,7 @@
+ #include <ImfInputFile.h>
+ #include <ImfChannelList.h>
+ #include <ImathBox.h>
++#include <ImfRgbaFile.h>
+ #include "grfmt_base.hpp"
+ 
+ namespace cv
