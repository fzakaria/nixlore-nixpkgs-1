From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] itk_4_13: init at 4.13.3
Date: Sat, 01 Mar 2025 09:50:28 +0000
Message-ID: <386032.patch.fd477d2d7785@nixpkgs.nixlore.dev>
In-Reply-To: <386032@nixpkgs.nixlore.dev>
References: <386032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386032/commits/fd477d2d7785b0c11a13063a0fd1cf3be96f6d51
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* an old version of itk with extra configuration required for OTB 9.0.0
---
 .../ot/otb/itk_4_13/itk-1-fftw-all.diff       |  31 ++++
 .../ot/otb/itk_4_13/itk-2-itktestlib-all.diff |  35 +++++
 ...remove-gcc-version-debian-medteam-all.diff | 104 +++++++++++++
 pkgs/by-name/ot/otb/itk_4_13/package.nix      | 147 ++++++++++++++++++
 4 files changed, 317 insertions(+)
 create mode 100644 pkgs/by-name/ot/otb/itk_4_13/itk-1-fftw-all.diff
 create mode 100644 pkgs/by-name/ot/otb/itk_4_13/itk-2-itktestlib-all.diff
 create mode 100644 pkgs/by-name/ot/otb/itk_4_13/itk-3-remove-gcc-version-debian-medteam-all.diff
 create mode 100644 pkgs/by-name/ot/otb/itk_4_13/package.nix

diff --git a/pkgs/by-name/ot/otb/itk_4_13/itk-1-fftw-all.diff b/pkgs/by-name/ot/otb/itk_4_13/itk-1-fftw-all.diff
new file mode 100644
index 000000000000..8b7769bfb6b1
--- /dev/null
+++ b/pkgs/by-name/ot/otb/itk_4_13/itk-1-fftw-all.diff
@@ -0,0 +1,31 @@
+diff -burN InsightToolkit-4.10.0.orig/CMake/FindFFTW.cmake InsightToolkit-4.10.0/CMake/FindFFTW.cmake
+--- InsightToolkit-4.10.0.orig/CMake/FindFFTW.cmake	2016-06-16 14:21:15.226203872 +0200
++++ InsightToolkit-4.10.0/CMake/FindFFTW.cmake	2016-06-16 14:23:48.966202670 +0200
+@@ -35,14 +35,12 @@
+   set(FFTW_LIB_SEARCHPATH
+     ${FFTW_INSTALL_BASE_PATH}/lib
+     ${FFTW_INSTALL_BASE_PATH}/lib64
+-    /usr/lib/fftw
+-    /usr/local/lib/fftw
+   )
+ 
+   if(ITK_USE_FFTWD)
+     mark_as_advanced(FFTWD_LIB)
+-    find_library(FFTWD_LIB fftw3 ${FFTW_LIB_SEARCHPATH}) #Double Precision Lib
+-    find_library(FFTWD_THREADS_LIB fftw3_threads ${FFTW_LIB_SEARCHPATH}) #Double Precision Lib only if compiled with threads support
++    find_library(FFTWD_LIB fftw3 ${FFTW_LIB_SEARCHPATH} NO_DEFAULT_PATH) #Double Precision Lib
++    find_library(FFTWD_THREADS_LIB fftw3_threads ${FFTW_LIB_SEARCHPATH} NO_DEFAULT_PATH) #Double Precision Lib only if compiled with threads support
+ 
+     if(FFTWD_LIB)
+       set(FFTWD_FOUND 1)
+@@ -55,8 +53,8 @@
+ 
+   if(ITK_USE_FFTWF)
+     mark_as_advanced(FFTWF_LIB)
+-    find_library(FFTWF_LIB fftw3f ${FFTW_LIB_SEARCHPATH}) #Single Precision Lib
+-    find_library(FFTWF_THREADS_LIB fftw3f_threads ${FFTW_LIB_SEARCHPATH}) #Single Precision Lib only if compiled with threads support
++    find_library(FFTWF_LIB fftw3f ${FFTW_LIB_SEARCHPATH} NO_DEFAULT_PATH) #Single Precision Lib
++    find_library(FFTWF_THREADS_LIB fftw3f_threads ${FFTW_LIB_SEARCHPATH} NO_DEFAULT_PATH) #Single Precision Lib only if compiled with threads support
+ 
+     if(FFTWF_LIB)
+       set(FFTWF_FOUND 1)
diff --git a/pkgs/by-name/ot/otb/itk_4_13/itk-2-itktestlib-all.diff b/pkgs/by-name/ot/otb/itk_4_13/itk-2-itktestlib-all.diff
new file mode 100644
index 000000000000..dc0b0cbdbb7e
--- /dev/null
+++ b/pkgs/by-name/ot/otb/itk_4_13/itk-2-itktestlib-all.diff
@@ -0,0 +1,35 @@
+diff -burN InsightToolkit-4.12.0.orig/Modules/ThirdParty/VNL/src/CMakeLists.txt InsightToolkit-4.12.0/Modules/ThirdParty/VNL/src/CMakeLists.txt
+--- InsightToolkit-4.12.0.orig/Modules/ThirdParty/VNL/src/CMakeLists.txt	2017-08-22 11:53:55.960938649 +0200
++++ InsightToolkit-4.12.0/Modules/ThirdParty/VNL/src/CMakeLists.txt	2017-08-22 11:56:07.289820954 +0200
+@@ -18,10 +18,14 @@
+ # Retrive the variable type to CACHE.
+ set(BUILD_EXAMPLES ${BUILD_EXAMPLES} CACHE BOOL "Build the examples from the ITK Software Guide." FORCE)
+ 
+-foreach(lib itkvcl itkv3p_netlib itktestlib itkvnl itkvnl_algo itknetlib)
++foreach(lib itkvcl itkv3p_netlib itkvnl itkvnl_algo itknetlib)
+   itk_module_target(${lib} NO_INSTALL)
+ endforeach()
+ 
++if(BUILD_TESTING)
++  itk_module_target(itktestlib NO_INSTALL)
++endif()
++
+ foreach(exe
+     netlib_integral_test
+     netlib_lbfgs_example
+diff -burN InsightToolkit-4.12.0.orig/Modules/ThirdParty/VNL/src/vxl/core/CMakeLists.txt InsightToolkit-4.12.0/Modules/ThirdParty/VNL/src/vxl/core/CMakeLists.txt
+--- InsightToolkit-4.12.0.orig/Modules/ThirdParty/VNL/src/vxl/core/CMakeLists.txt	2017-08-22 11:53:55.960938649 +0200
++++ InsightToolkit-4.12.0/Modules/ThirdParty/VNL/src/vxl/core/CMakeLists.txt	2017-08-22 11:56:56.410150930 +0200
+@@ -131,8 +131,10 @@
+   set(CORE_VIDEO_FOUND OFF CACHE INTERNAL "VXL core video libraries built")
+ endif ()
+ 
+-# common test executable
+-add_subdirectory(testlib)
++# common test executable if testing enabled
++if(BUILD_TESTING)
++  add_subdirectory(testlib)
++endif()
+ 
+ # Tests that check and output the vxl configuration
+ # NOTE: some external projects remove the tests directory (aka ITK)
diff --git a/pkgs/by-name/ot/otb/itk_4_13/itk-3-remove-gcc-version-debian-medteam-all.diff b/pkgs/by-name/ot/otb/itk_4_13/itk-3-remove-gcc-version-debian-medteam-all.diff
new file mode 100644
index 000000000000..4ee283976202
--- /dev/null
+++ b/pkgs/by-name/ot/otb/itk_4_13/itk-3-remove-gcc-version-debian-medteam-all.diff
@@ -0,0 +1,104 @@
+--- a/Modules/ThirdParty/VNL/src/vxl/vcl/vcl_compiler.h
++++ b/Modules/ThirdParty/VNL/src/vxl/vcl/vcl_compiler.h
+@@ -43,85 +43,7 @@
+ #endif
+ 
+ #if defined(__GNUC__) && !defined(__ICC) // icc 8.0 defines __GNUC__
+-# define VCL_GCC
+-# if (__GNUC__ < 4)
+-#  error "forget it."
+-# elif (__GNUC__==4)
+-#  define VCL_GCC_4
+-#  if (__GNUC_MINOR__ > 0 )
+-#   define VCL_GCC_41
+-#  else
+-#   define VCL_GCC_40
+-#  endif
+-# elif (__GNUC__==5)
+-#  define VCL_GCC_5
+-#  if (__GNUC_MINOR__ > 2 )
+-#   define VCL_GCC_53
+-#  elif (__GNUC_MINOR__ > 1 )
+-#   define VCL_GCC_52
+-#  elif (__GNUC_MINOR__ > 0 )
+-#   define VCL_GCC_51
+-#  else
+-#   define VCL_GCC_50
+-#  endif
+-# elif (__GNUC__==6)
+-#  define VCL_GCC_6
+-#  if (__GNUC_MINOR__ > 2 )
+-#   define VCL_GCC_63
+-#  elif (__GNUC_MINOR__ > 1 )
+-#   define VCL_GCC_62
+-#  elif (__GNUC_MINOR__ > 0 )
+-#   define VCL_GCC_61
+-#  else
+-#   define VCL_GCC_60
+-#  endif
+-# elif (__GNUC__==7)
+-#  define VCL_GCC_7
+-#  if (__GNUC_MINOR__ > 2 )
+-#   define VCL_GCC_73
+-#  elif (__GNUC_MINOR__ > 1 )
+-#   define VCL_GCC_72
+-#  elif (__GNUC_MINOR__ > 0 )
+-#   define VCL_GCC_71
+-#  else
+-#   define VCL_GCC_70
+-#  endif
+-# elif (__GNUC__==8)
+-#  define VCL_GCC_8
+-#  if (__GNUC_MINOR__ > 2 )
+-#   define VCL_GCC_83
+-#  elif (__GNUC_MINOR__ > 1 )
+-#   define VCL_GCC_82
+-#  elif (__GNUC_MINOR__ > 0 )
+-#   define VCL_GCC_81
+-#  else
+-#   define VCL_GCC_80
+-#  endif
+-# elif (__GNUC__==9)
+-#  define VCL_GCC_9
+-#  if (__GNUC_MINOR__ > 2 )
+-#   define VCL_GCC_93
+-#  elif (__GNUC_MINOR__ > 1 )
+-#   define VCL_GCC_92
+-#  elif (__GNUC_MINOR__ > 0 )
+-#   define VCL_GCC_91
+-#  else
+-#   define VCL_GCC_90
+-#  endif
+-# elif (__GNUC__==10)
+-#  define VCL_GCC_10
+-#  if (__GNUC_MINOR__ > 2 )
+-#   define VCL_GCC_103
+-#  elif (__GNUC_MINOR__ > 1 )
+-#   define VCL_GCC_102
+-#  elif (__GNUC_MINOR__ > 0 )
+-#   define VCL_GCC_101
+-#  else
+-#   define VCL_GCC_100
+-#  endif
+-# else
+-#  error "Dunno about this gcc"
+-# endif
++# define VCL_GCC_73
+ #endif
+ 
+ #if defined(_WIN32) || defined(WIN32)
+--- a/Modules/ThirdParty/VNL/src/vxl/vcl/tests/test_preprocessor.cxx
++++ b/Modules/ThirdParty/VNL/src/vxl/vcl/tests/test_preprocessor.cxx
+@@ -64,6 +64,12 @@
+   ++minor_count;
+ #endif
+ 
++#ifdef VCL_GCC_73
++  ++compiler_count;
++  ++major_count;
++  ++minor_count;
++#endif
++
+ #ifdef VCL_VC
+   ++compiler_count;
+ #endif
diff --git a/pkgs/by-name/ot/otb/itk_4_13/package.nix b/pkgs/by-name/ot/otb/itk_4_13/package.nix
new file mode 100644
index 000000000000..783a2c92ff06
--- /dev/null
+++ b/pkgs/by-name/ot/otb/itk_4_13/package.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  expat,
+  fftw,
+  fftwFloat,
+  hdf5-cpp,
+  libjpeg,
+  libtiff,
+  libpng,
+  libuuid,
+  xz,
+  vtk,
+  zlib,
+}:
+# this ITK version is old and is only required for OTB package
+# https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads#L149
+stdenv.mkDerivation (finalAttrs: {
+  pname = "itk";
+  version = "4.13.3";
+
+  src = fetchFromGitHub {
+    owner = "InsightSoftwareConsortium";
+    repo = "ITK";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lcoJ+H+nVlvleBqbmupu+yg+4iZQ4mTs9pt1mQac+xg=";
+  };
+
+  # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/tree/develop/SuperBuild/patches/ITK?ref_type=heads
+  patches = [
+    ./itk-1-fftw-all.diff
+    ./itk-2-itktestlib-all.diff
+    ./itk-3-remove-gcc-version-debian-medteam-all.diff
+  ];
+
+  # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" false)
+    (lib.cmakeBool "BUILD_EXAMPLES" false)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "ITK_BUILD_DEFAULT_MODULES" false)
+    (lib.cmakeBool "ITKGroup_Core" false)
+    (lib.cmakeBool "ITK_FORBID_DOWNLOADS" true)
+    (lib.cmakeBool "ITK_USE_SYSTEM_LIBRARIES" true) # finds common libraries e.g. hdf5, libpng, libtiff, libjpeg, zlib etc
+    (lib.cmakeBool "Module_ITKCommon" true)
+    (lib.cmakeBool "Module_ITKFiniteDifference" true)
+    (lib.cmakeBool "Module_ITKGPUCommon" true)
+    (lib.cmakeBool "Module_ITKGPUFiniteDifference" true)
+    (lib.cmakeBool "Module_ITKImageAdaptors" true)
+    (lib.cmakeBool "Module_ITKImageFunction" true)
+    (lib.cmakeBool "Module_ITKMesh" true)
+    (lib.cmakeBool "Module_ITKQuadEdgeMesh" true)
+    (lib.cmakeBool "Module_ITKSpatialObjects" true)
+    (lib.cmakeBool "Module_ITKTransform" true)
+    (lib.cmakeBool "Module_ITKTransformFactory" true)
+    (lib.cmakeBool "Module_ITKIOTransformBase" true)
+    (lib.cmakeBool "Module_ITKIOTransformInsightLegacy" true)
+    (lib.cmakeBool "Module_ITKIOTransformMatlab" true)
+    (lib.cmakeBool "Module_ITKAnisotropicSmoothing" true)
+    (lib.cmakeBool "Module_ITKAntiAlias" true)
+    (lib.cmakeBool "Module_ITKBiasCorrection" true)
+    (lib.cmakeBool "Module_ITKBinaryMathematicalMorphology" true)
+    (lib.cmakeBool "Module_ITKColormap" true)
+    (lib.cmakeBool "Module_ITKConvolution" true)
+    (lib.cmakeBool "Module_ITKCurvatureFlow" true)
+    (lib.cmakeBool "Module_ITKDeconvolution" true)
+    (lib.cmakeBool "Module_ITKDenoising" true)
+    (lib.cmakeBool "Module_ITKDisplacementField" true)
+    (lib.cmakeBool "Module_ITKDistanceMap" true)
+    (lib.cmakeBool "Module_ITKFastMarching" true)
+    (lib.cmakeBool "Module_ITKFFT" true)
+    (lib.cmakeBool "Module_ITKGPUAnisotropicSmoothing" true)
+    (lib.cmakeBool "Module_ITKGPUImageFilterBase" true)
+    (lib.cmakeBool "Module_ITKGPUSmoothing" true)
+    (lib.cmakeBool "Module_ITKGPUThresholding" true)
+    (lib.cmakeBool "Module_ITKImageCompare" true)
+    (lib.cmakeBool "Module_ITKImageCompose" true)
+    (lib.cmakeBool "Module_ITKImageFeature" true)
+    (lib.cmakeBool "Module_ITKImageFilterBase" true)
+    (lib.cmakeBool "Module_ITKImageFusion" true)
+    (lib.cmakeBool "Module_ITKImageGradient" true)
+    (lib.cmakeBool "Module_ITKImageGrid" true)
+    (lib.cmakeBool "Module_ITKImageIntensity" true)
+    (lib.cmakeBool "Module_ITKImageLabel" true)
+    (lib.cmakeBool "Module_ITKImageSources" true)
+    (lib.cmakeBool "Module_ITKImageStatistics" true)
+    (lib.cmakeBool "Module_ITKLabelMap" true)
+    (lib.cmakeBool "Module_ITKMathematicalMorphology" true)
+    (lib.cmakeBool "Module_ITKPath" true)
+    (lib.cmakeBool "Module_ITKQuadEdgeMeshFiltering" true)
+    (lib.cmakeBool "Module_ITKSmoothing" true)
+    (lib.cmakeBool "Module_ITKSpatialFunction" true)
+    (lib.cmakeBool "Module_ITKThresholding" true)
+    (lib.cmakeBool "Module_ITKEigen" true)
+    (lib.cmakeBool "Module_ITKNarrowBand" true)
+    (lib.cmakeBool "Module_ITKNeuralNetworks" true)
+    (lib.cmakeBool "Module_ITKOptimizers" true)
+    (lib.cmakeBool "Module_ITKOptimizersv4" true)
+    (lib.cmakeBool "Module_ITKPolynomials" true)
+    (lib.cmakeBool "Module_ITKStatistics" true)
+    (lib.cmakeBool "Module_ITKRegistrationCommon" true)
+    (lib.cmakeBool "Module_ITKGPURegistrationCommon" true)
+    (lib.cmakeBool "Module_ITKGPUPDEDeformableRegistration" true)
+    (lib.cmakeBool "Module_ITKMetricsv4" true)
+    (lib.cmakeBool "Module_ITKPDEDeformableRegistration" true)
+    (lib.cmakeBool "Module_ITKRegistrationMethodsv4" true)
+    (lib.cmakeBool "Module_ITKClassifiers" true)
+    (lib.cmakeBool "Module_ITKConnectedComponents" true)
+    (lib.cmakeBool "Module_ITKDeformableMesh" true)
+    (lib.cmakeBool "Module_ITKKLMRegionGrowing" true)
+    (lib.cmakeBool "Module_ITKLabelVoting" true)
+    (lib.cmakeBool "Module_ITKLevelSets" true)
+    (lib.cmakeBool "Module_ITKLevelSetsv4" true)
+    (lib.cmakeBool "Module_ITKMarkovRandomFieldsClassifiers" true)
+    (lib.cmakeBool "Module_ITKRegionGrowing" true)
+    (lib.cmakeBool "Module_ITKSignedDistanceFunction" true)
+    (lib.cmakeBool "Module_ITKVoronoi" true)
+    (lib.cmakeBool "Module_ITKWatersheds" true)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    xz
+  ];
+  buildInputs = [ libuuid ];
+  propagatedBuildInputs = [
+    # similar to 5.2.x, we progagate these inputs for OTB
+    expat
+    fftw
+    fftwFloat
+    hdf5-cpp
+    libjpeg
+    libpng
+    libtiff
+    zlib
+  ];
+
+  meta = {
+    description = "Insight Segmentation and Registration Toolkit";
+    homepage = "https://www.itk.org";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ daspk04 ];
+    platforms = with lib.platforms; linux;
+  };
+})
