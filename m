From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] otb: update otb-itk 4.13 -> 5.3
Date: Tue, 18 Feb 2025 10:09:11 +0000
Message-ID: <383071.patch.c9472b3a93af@nixpkgs.nixlore.dev>
In-Reply-To: <383071@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071/commits/c9472b3a93af4dc69b60164cc2bbc26fe4658821
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Replaced ITK 4.13 with ITK 5.3 for the OTB package to comply with updated requirements.
* Refactored to use override to build the ITK version needed for OTB.
* Removed old ITK patches and added new ones for GCC 13 and ITK-specific configurations.
---
 pkgs/by-name/ot/otb/itk-1-fftw-all.diff       |  32 ++++
 .../ot/otb/itk-2-totalprogress-all.diff       |   9 +
 pkgs/by-name/ot/otb/package.nix               | 176 ++++++++++++++++--
 3 files changed, 201 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/ot/otb/itk-1-fftw-all.diff
 create mode 100644 pkgs/by-name/ot/otb/itk-2-totalprogress-all.diff

diff --git a/pkgs/by-name/ot/otb/itk-1-fftw-all.diff b/pkgs/by-name/ot/otb/itk-1-fftw-all.diff
new file mode 100644
index 000000000000..58b31759c4b0
--- /dev/null
+++ b/pkgs/by-name/ot/otb/itk-1-fftw-all.diff
@@ -0,0 +1,32 @@
+diff -burN ITK-5.0.0.orig/CMake/FindFFTW.cmake ITK-5.0.0/CMake/FindFFTW.cmake
+--- ITK-5.0.0.orig/CMake/FindFFTW.cmake	2019-05-22 17:54:36.000000000 +0200
++++ ITK-5.0.0/CMake/FindFFTW.cmake	2019-06-24 16:45:46.316235664 +0200
+@@ -59,7 +59,7 @@
+   if(ITK_USE_CUFFTW)
+     find_path(CUFFTW_INCLUDE_PATH cufftw.h ${FFTW_INC_SEARCHPATH})
+   else()
+-    find_path(FFTW_INCLUDE_PATH fftw3.h ${FFTW_INC_SEARCHPATH})
++    find_path(FFTW_INCLUDE_PATH fftw3.h NO_DEFAULT_PATH)
+   endif()
+ 
+   if(FFTW_INCLUDE_PATH)
+@@ -183,7 +189,7 @@
+     if(ITK_USE_FFTWD)
+       mark_as_advanced(FFTWD_BASE_LIB FFTWD_THREADS_LIB FFTWD_LIBRARIES)
+-      find_library(FFTWD_BASE_LIB fftw3 ${FFTW_LIB_SEARCHPATH}) #Double Precision Lib
+-      find_library(FFTWD_THREADS_LIB fftw3_threads ${FFTW_LIB_SEARCHPATH}) #Double Precision Lib only if compiled with threads support
++      find_library(FFTWD_BASE_LIB fftw3 ${FFTW_LIB_SEARCHPATH}  NO_DEFAULT_PATH) #Double Precision Lib
++      find_library(FFTWD_THREADS_LIB fftw3_threads ${FFTW_LIB_SEARCHPATH}  NO_DEFAULT_PATH) #Double Precision Lib only if compiled with threads support
+ 
+       if(FFTWD_BASE_LIB)
+         set(FFTWD_FOUND 1)
+@@ -203,7 +209,7 @@
+     if(ITK_USE_FFTWF)
+       mark_as_advanced(FFTWF_BASE_LIB FFTWF_THREADS_LIB FFTWF_LIBRARIES)
+-      find_library(FFTWF_BASE_LIB fftw3f ${FFTW_LIB_SEARCHPATH}) #Single Precision Lib
+-      find_library(FFTWF_THREADS_LIB fftw3f_threads ${FFTW_LIB_SEARCHPATH}) #Single Precision Lib only if compiled with threads support
++      find_library(FFTWF_BASE_LIB fftw3f ${FFTW_LIB_SEARCHPATH}  NO_DEFAULT_PATH) #Single Precision Lib
++      find_library(FFTWF_THREADS_LIB fftw3f_threads ${FFTW_LIB_SEARCHPATH}  NO_DEFAULT_PATH) #Single Precision Lib only if compiled with threads support
+ 
+       if(FFTWF_BASE_LIB)
+         set(FFTWF_FOUND 1)
diff --git a/pkgs/by-name/ot/otb/itk-2-totalprogress-all.diff b/pkgs/by-name/ot/otb/itk-2-totalprogress-all.diff
new file mode 100644
index 000000000000..65ae77e6559c
--- /dev/null
+++ b/pkgs/by-name/ot/otb/itk-2-totalprogress-all.diff
@@ -0,0 +1,9 @@
+diff -burN ITK-5.3.0.orig/Modules/Filtering/MathematicalMorphology/include/itkVanHerkGilWermanErodeDilateImageFilter.hxx ITK-5.3.0/Modules/Filtering/MathematicalMorphology/include/itkVanHerkGilWermanErodeDilateImageFilter.hxx
+--- ITK-5.3.0.orig/Modules/Filtering/MathematicalMorphology/include/itkVanHerkGilWermanErodeDilateImageFilter.hxx	2024-08-23 17:54:36.000000000 +0200
++++ ITK-5.3.0/Modules/Filtering/MathematicalMorphology/include/itkVanHerkGilWermanErodeDilateImageFilter.hxx	2024-08-23 16:45:46.316235664 +0200
+@@ -21,4 +21,4 @@
+#include "itkImageRegionIterator.h"
+
+#include "itkVanHerkGilWermanUtilities.h"
+-
++#include "itkTotalProgressReporter.h"
diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
index 921e00d29e6b..a18fbe34cd56 100644
--- a/pkgs/by-name/ot/otb/package.nix
+++ b/pkgs/by-name/ot/otb/package.nix
@@ -2,6 +2,7 @@
   cmake,
   callPackage,
   fetchFromGitHub,
+  fetchpatch,
   makeWrapper,
   lib,
   stdenv,
@@ -9,7 +10,10 @@
   which,
   boost,
   curl,
+  eigen,
+  fftwFloat,
   gdal,
+  itk,
   libsvm,
   libgeotiff,
   muparser,
@@ -36,7 +40,144 @@ let
   pythonInputs =
     optionals enablePython (with python3.pkgs; [ numpy ]) ++ (extraPythonPackages python3.pkgs);
 
-  otb-itk = callPackage ./itk_4_13/package.nix { };
+  # ITK configs for OTB requires 5.3.0 and
+  # filter out gdcm, libminc from list of ITK deps as it's not needed for OTB
+  itkVersion = "5.3.0";
+  itkDepsToRemove = [
+    "gdcm"
+    "libminc"
+  ];
+  itkIsInDepsToRemove = dep: builtins.any (d: d == dep.name) itkDepsToRemove;
+
+  # override the ITK version with OTB version
+  # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads#L145
+  otb-itk = (itk.override { enableRtk = false; }).overrideAttrs (oldArgs: {
+    version = itkVersion;
+    src = fetchFromGitHub {
+      owner = "InsightSoftwareConsortium";
+      repo = "ITK";
+      tag = "v${itkVersion}";
+      hash = "sha256-+qCd8Jzpl5fEPTUpLyjjFBkfgCn3+Lf4pi8QnjCwofs=";
+    };
+
+    # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/tree/develop/SuperBuild/patches/ITK?ref_type=heads
+    patches = oldArgs.patches or [ ] ++ [
+      ./itk-1-fftw-all.diff
+      ./itk-2-totalprogress-all.diff
+      # add gcc13 patch for itk 5.3.0 as well
+      (fetchpatch {
+        name = "fix-gcc13-build";
+        url = "https://github.com/InsightSoftwareConsortium/ITK/commit/9a719a0d2f5f489eeb9351b0ef913c3693147a4f.patch";
+        hash = "sha256-dDyqYOzo91afR8W7k2N64X6l7t6Ws1C9iuRkWHUe0fg=";
+      })
+    ];
+
+    cmakeFlags = oldArgs.cmakeFlags or [ ] ++ [
+      (lib.cmakeBool "ITK_USE_SYSTEM_EIGEN" true)
+
+      # turn off all the itk modules from nixpkgs
+      (lib.cmakeBool "ITK_USE_SYSTEM_GDCM" false)
+      (lib.cmakeBool "ITK_USE_SYSTEM_MINC" false)
+      (lib.cmakeBool "Module_ITKMINC" false)
+      (lib.cmakeBool "Module_ITKIOMINC" false)
+      (lib.cmakeBool "Module_ITKIOTransformMINC" false)
+      (lib.cmakeBool "Module_SimpleITKFilters" false)
+      (lib.cmakeBool "Module_ITKReview" false)
+      (lib.cmakeBool "Module_MGHIO" false)
+      (lib.cmakeBool "Module_AdaptiveDenoising" false)
+      (lib.cmakeBool "Module_GenericLabelInterpolator" false)
+
+      # enable itk modules for otb
+      # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads
+      # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads#L143
+      (lib.cmakeBool "BUILD_TESTING" false)
+      (lib.cmakeBool "ITK_BUILD_DEFAULT_MODULES" false)
+      (lib.cmakeBool "ITKGroup_Core" false)
+      (lib.cmakeBool "Module_ITKCommon" true)
+      (lib.cmakeBool "Module_ITKFiniteDifference" true)
+      (lib.cmakeBool "Module_ITKGPUCommon" true)
+      (lib.cmakeBool "Module_ITKGPUFiniteDifference" true)
+      (lib.cmakeBool "Module_ITKImageAdaptors" true)
+      (lib.cmakeBool "Module_ITKImageFunction" true)
+      (lib.cmakeBool "Module_ITKMesh" true)
+      (lib.cmakeBool "Module_ITKQuadEdgeMesh" true)
+      (lib.cmakeBool "Module_ITKSpatialObjects" true)
+      (lib.cmakeBool "Module_ITKTransform" true)
+      (lib.cmakeBool "Module_ITKAnisotropicSmoothing" true)
+      (lib.cmakeBool "Module_ITKAntiAlias" true)
+      (lib.cmakeBool "Module_ITKBiasCorrection" true)
+      (lib.cmakeBool "Module_ITKBinaryMathematicalMorphology" true)
+      (lib.cmakeBool "Module_ITKColormap" true)
+      (lib.cmakeBool "Module_ITKConvolution" true)
+      (lib.cmakeBool "Module_ITKCurvatureFlow" true)
+      (lib.cmakeBool "Module_ITKDeconvolution" true)
+      (lib.cmakeBool "Module_ITKDenoising" true)
+      (lib.cmakeBool "Module_ITKDisplacementField" true)
+      (lib.cmakeBool "Module_ITKDistanceMap" true)
+      (lib.cmakeBool "Module_ITKFastMarching" true)
+      (lib.cmakeBool "Module_ITKFFT" true)
+      (lib.cmakeBool "Module_ITKGPUAnisotropicSmoothing" true)
+      (lib.cmakeBool "Module_ITKGPUImageFilterBase" true)
+      (lib.cmakeBool "Module_ITKGPUSmoothing" true)
+      (lib.cmakeBool "Module_ITKGPUThresholding" true)
+      (lib.cmakeBool "Module_ITKImageCompare" true)
+      (lib.cmakeBool "Module_ITKImageCompose" true)
+      (lib.cmakeBool "Module_ITKImageFeature" true)
+      (lib.cmakeBool "Module_ITKImageFilterBase" true)
+      (lib.cmakeBool "Module_ITKImageFusion" true)
+      (lib.cmakeBool "Module_ITKImageGradient" true)
+      (lib.cmakeBool "Module_ITKImageGrid" true)
+      (lib.cmakeBool "Module_ITKImageIntensity" true)
+      (lib.cmakeBool "Module_ITKImageLabel" true)
+      (lib.cmakeBool "Module_ITKImageSources" true)
+      (lib.cmakeBool "Module_ITKImageStatistics" true)
+      (lib.cmakeBool "Module_ITKLabelMap" true)
+      (lib.cmakeBool "Module_ITKMathematicalMorphology" true)
+      (lib.cmakeBool "Module_ITKPath" true)
+      (lib.cmakeBool "Module_ITKQuadEdgeMeshFiltering" true)
+      (lib.cmakeBool "Module_ITKSmoothing" true)
+      (lib.cmakeBool "Module_ITKSpatialFunction" true)
+      (lib.cmakeBool "Module_ITKThresholding" true)
+      (lib.cmakeBool "Module_ITKEigen" true)
+      (lib.cmakeBool "Module_ITKNarrowBand" true)
+      (lib.cmakeBool "Module_ITKOptimizers" true)
+      (lib.cmakeBool "Module_ITKOptimizersv4" true)
+      (lib.cmakeBool "Module_ITKPolynomials" true)
+      (lib.cmakeBool "Module_ITKStatistics" true)
+      (lib.cmakeBool "Module_ITKRegistrationCommon" true)
+      (lib.cmakeBool "Module_ITKGPURegistrationCommon" true)
+      (lib.cmakeBool "Module_ITKGPUPDEDeformableRegistration" true)
+      (lib.cmakeBool "Module_ITKMetricsv4" true)
+      (lib.cmakeBool "Module_ITKPDEDeformableRegistration" true)
+      (lib.cmakeBool "Module_ITKRegistrationMethodsv4" true)
+      (lib.cmakeBool "Module_ITKClassifiers" true)
+      (lib.cmakeBool "Module_ITKConnectedComponents" true)
+      (lib.cmakeBool "Module_ITKDeformableMesh" true)
+      (lib.cmakeBool "Module_ITKKLMRegionGrowing" true)
+      (lib.cmakeBool "Module_ITKLabelVoting" true)
+      (lib.cmakeBool "Module_ITKLevelSets" true)
+      (lib.cmakeBool "Module_ITKLevelSetsv4" true)
+      (lib.cmakeBool "Module_ITKMarkovRandomFieldsClassifiers" true)
+      (lib.cmakeBool "Module_ITKRegionGrowing" true)
+      (lib.cmakeBool "Module_ITKSignedDistanceFunction" true)
+      (lib.cmakeBool "Module_ITKVoronoi" true)
+      (lib.cmakeBool "Module_ITKWatersheds" true)
+    ];
+
+    buildInputs = oldArgs.buildInputs or [ ] ++ [
+      # add eigen as well as itk nixpkgs doesn't add it for version lower than 5.4.0
+      eigen
+    ];
+
+    propagatedBuildInputs =
+      lib.lists.filter (pkg: !(itkIsInDepsToRemove pkg)) oldArgs.propagatedBuildInputs or [ ]
+      ++ [
+        # the only missing dependency for OTB from itk propagated list
+        fftwFloat
+      ];
+
+  });
+
   otb-shark = shark.override { enableOpenMP = enableOpenMP; };
 
 in
@@ -73,21 +214,24 @@ stdenv.mkDerivation (finalAttrs: {
     ++ optional enablePython "-DOTB_WRAP_PYTHON=ON"
     ++ optional finalAttrs.doInstallCheck "-DBUILD_TESTING=ON";
 
-  propagatedBuildInputs = [
-    boost
-    curl
-    gdal
-    libgeotiff
-    libsvm
-    muparser
-    muparserx
-    opencv
-    otb-itk
-    otb-shark
-    perl
-    swig
-    tinyxml
-  ] ++ optionals enablePython ([ python3 ] ++ pythonInputs);
+  propagatedBuildInputs =
+    [
+      boost
+      curl
+      gdal
+      libgeotiff
+      libsvm
+      muparser
+      muparserx
+      opencv
+      otb-itk
+      otb-shark
+      perl
+      swig
+      tinyxml
+    ]
+    ++ otb-itk.propagatedBuildInputs
+    ++ optionals enablePython ([ python3 ] ++ pythonInputs);
 
   doInstallCheck = false;
 
