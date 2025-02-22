From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] rocm-6: reapply ISA compatibility and UB patches
Date: Sat, 22 Feb 2025 05:55:48 +0000
Message-ID: <384159.patch.ecec98d9de59@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/ecec98d9de59be40bfbf73d89736819eb9c939e0
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...0001-handle-v1-of-compressed-fatbins.patch | 176 ------------------
 .../rocm-modules/6/clr/default.nix            |  49 ++---
 .../rocm-modules/6/hipblaslt/default.nix      |   1 +
 .../rocm-modules/6/llvm/default.nix           |   8 +-
 .../rocm-modules/6/rocblas/default.nix        |  12 +-
 .../6/rocblas/offload-compress.diff           |  68 -------
 .../6/rocblas/offload-compress.py             |  85 ---------
 .../rocm-modules/6/rocm-comgr/default.nix     |  16 ++
 .../rocm-modules/6/rocm-runtime/default.nix   |   2 +-
 .../rocm-modules/6/rocm-runtime/ub.patch      |  66 -------
 .../rocm-modules/6/tensile/default.nix        |   6 +
 11 files changed, 64 insertions(+), 425 deletions(-)
 delete mode 100644 pkgs/development/rocm-modules/6/clr/0001-handle-v1-of-compressed-fatbins.patch
 delete mode 100644 pkgs/development/rocm-modules/6/rocblas/offload-compress.diff
 delete mode 100644 pkgs/development/rocm-modules/6/rocblas/offload-compress.py
 delete mode 100644 pkgs/development/rocm-modules/6/rocm-runtime/ub.patch

diff --git a/pkgs/development/rocm-modules/6/clr/0001-handle-v1-of-compressed-fatbins.patch b/pkgs/development/rocm-modules/6/clr/0001-handle-v1-of-compressed-fatbins.patch
deleted file mode 100644
index a48579d1d538..000000000000
--- a/pkgs/development/rocm-modules/6/clr/0001-handle-v1-of-compressed-fatbins.patch
+++ /dev/null
@@ -1,176 +0,0 @@
-From 26a65d37e388c25898a13b60a42ab606d63fda2e Mon Sep 17 00:00:00 2001
-From: Tom Rix <Tom.Rix@amd.com>
-Date: Fri, 25 Oct 2024 08:38:53 -0700
-Subject: [PATCH] handle v1 of compressed fatbins
-
-The size of the compressed modules is needed to uncompress them but
-that information is only stored in the header in v2.
-
-Because the uncompressed size is known, the compressed size can be
-greater than what it actually is.
-
-So if v1 is detected use the maximum possible size.
-
-Signed-off-by: Tom Rix <Tom.Rix@amd.com>
----
- hipamd/src/hip_code_object.cpp | 9 ++++++---
- hipamd/src/hip_code_object.hpp | 2 +-
- hipamd/src/hip_fatbin.cpp      | 8 +++++---
- hipamd/src/hip_fatbin.hpp      | 2 +-
- rocclr/os/os.hpp               | 2 +-
- rocclr/os/os_posix.cpp         | 3 ++-
- rocclr/os/os_win32.cpp         | 2 +-
- 7 files changed, 17 insertions(+), 11 deletions(-)
-
-diff --git a/hipamd/src/hip_code_object.cpp b/hipamd/src/hip_code_object.cpp
-index 73b9e2603c98..15098612ebf7 100644
---- a/hipamd/src/hip_code_object.cpp
-+++ b/hipamd/src/hip_code_object.cpp
-@@ -600,10 +600,13 @@ hipError_t CodeObject::extractCodeObjectFromFatBinary(
- }
- 
- // ================================================================================================
--size_t CodeObject::getFatbinSize(const void* data, const bool isCompressed) {
-+size_t CodeObject::getFatbinSize(const void* data, const bool isCompressed, size_t maximum_possible_size) {
-   if (isCompressed) {
-     const auto obheader = reinterpret_cast<const __ClangOffloadBundleCompressedHeader*>(data);
--    return obheader->totalSize;
-+    if (obheader->versionNumber > 1)
-+      return obheader->totalSize;
-+    else
-+      return maximum_possible_size;
-   } else {
-     const auto obheader = reinterpret_cast<const __ClangOffloadBundleUncompressedHeader*>(data);
-     const __ClangOffloadBundleInfo* desc = &obheader->desc[0];
-@@ -632,7 +635,7 @@ hipError_t CodeObject::extractCodeObjectFromFatBinaryUsingComgr(
-     return hipErrorInvalidKernelFile;
-   }
- 
--  if (size == 0) size = getFatbinSize(data, isCompressed);
-+  size = getFatbinSize(data, isCompressed, size);
- 
-   amd_comgr_data_t dataCodeObj{0};
-   amd_comgr_data_set_t dataSetBundled{0};
-diff --git a/hipamd/src/hip_code_object.hpp b/hipamd/src/hip_code_object.hpp
-index f0407f7bd48f..1dbcc2ab44e1 100644
---- a/hipamd/src/hip_code_object.hpp
-+++ b/hipamd/src/hip_code_object.hpp
-@@ -66,7 +66,7 @@ class CodeObject {
-   static bool IsClangOffloadMagicBundle(const void* data, bool& isCompressed);
- 
-   // Return size of fat bin
--  static size_t getFatbinSize(const void* data, const bool isCompressed = false);
-+  static size_t getFatbinSize(const void* data, const bool isCompressed = false, size_t maximum_possible_size = 0);
- 
-   /**
-      *  @brief Extract code object from fatbin using comgr unbundling action
-diff --git a/hipamd/src/hip_fatbin.cpp b/hipamd/src/hip_fatbin.cpp
-index 8b52e9f32fc6..1d39fa18b636 100644
---- a/hipamd/src/hip_fatbin.cpp
-+++ b/hipamd/src/hip_fatbin.cpp
-@@ -126,6 +126,7 @@ hipError_t FatBinaryInfo::ExtractFatBinaryUsingCOMGR(const std::vector<hip::Devi
-   amd_comgr_data_t data_object {0};
-   amd_comgr_status_t comgr_status = AMD_COMGR_STATUS_SUCCESS;
-   hipError_t hip_status = hipSuccess;
-+  size_t maximum_possible_size = 0;
- 
-   // If image was passed as a pointer to our hipMod* api, we can try to extract the file name
-   // if it was mapped by the app. Otherwise use the COMGR data API.
-@@ -135,7 +136,7 @@ hipError_t FatBinaryInfo::ExtractFatBinaryUsingCOMGR(const std::vector<hip::Devi
-       return hipErrorInvalidValue;
-     }
- 
--    if(!amd::Os::FindFileNameFromAddress(image_, &fname_, &foffset_)) {
-+    if(!amd::Os::FindFileNameFromAddress(image_, &fname_, &foffset_, &maximum_possible_size)) {
-       fname_ = std::string("");
-       foffset_ = 0;
-     }
-@@ -190,7 +191,7 @@ hipError_t FatBinaryInfo::ExtractFatBinaryUsingCOMGR(const std::vector<hip::Devi
-       size_t major = 0, minor = 0;
-       amd::Comgr::get_version(&major, &minor);
-       if (major >= 2 && minor >= 8) {
--        hip_status = ExtractFatBinaryUsingCOMGR(image_, devices);
-+	hip_status = ExtractFatBinaryUsingCOMGR(image_, maximum_possible_size, devices);
-         break;
-       } else if (isCompressed) {
-         LogPrintfError(
-@@ -467,6 +468,7 @@ hipError_t FatBinaryInfo::BuildProgram(const int device_id) {
- 
- // ================================================================================================
- hipError_t FatBinaryInfo::ExtractFatBinaryUsingCOMGR(const void *data,
-+    size_t maximum_possible_size,
-     const std::vector<hip::Device*>& devices) {
-   hipError_t hip_status = hipSuccess;
-   // At this line, image should be a valid ptr.
-@@ -481,7 +483,7 @@ hipError_t FatBinaryInfo::ExtractFatBinaryUsingCOMGR(const void *data,
-       device_names.push_back(devices[dev_idx]->devices()[0]->isa().isaName());
-     }
- 
--    hip_status = CodeObject::extractCodeObjectFromFatBinaryUsingComgr(data, 0,
-+    hip_status = CodeObject::extractCodeObjectFromFatBinaryUsingComgr(data, maximum_possible_size,
-       device_names, code_objs);
-     if (hip_status == hipErrorNoBinaryForGpu || hip_status == hipSuccess) {
-       for (size_t dev_idx = 0; dev_idx < devices.size(); ++dev_idx) {
-diff --git a/hipamd/src/hip_fatbin.hpp b/hipamd/src/hip_fatbin.hpp
-index 5c4ea29761af..afd3cb2a2061 100644
---- a/hipamd/src/hip_fatbin.hpp
-+++ b/hipamd/src/hip_fatbin.hpp
-@@ -79,7 +79,7 @@ public:
-      *
-      *  @see CodeObject::extractCodeObjectFromFatBinaryUsingComgr()
-      */
--  hipError_t ExtractFatBinaryUsingCOMGR(const void* data,
-+  hipError_t ExtractFatBinaryUsingCOMGR(const void* data, size_t maximum_possible_size,
-                                               const std::vector<hip::Device*>& devices);
-   hipError_t ExtractFatBinary(const std::vector<hip::Device*>& devices);
-   hipError_t AddDevProgram(const int device_id);
-diff --git a/rocclr/os/os.hpp b/rocclr/os/os.hpp
-index c9bd0b99e5cd..752f62f2f8c9 100644
---- a/rocclr/os/os.hpp
-+++ b/rocclr/os/os.hpp
-@@ -117,7 +117,7 @@ class Os : AllStatic {
- 
-   // Returns the file name & file offset of mapped memory if the file is mapped.
-   static bool FindFileNameFromAddress(const void* image, std::string* fname_ptr,
--                                      size_t* foffset_ptr);
-+                                      size_t* foffset_ptr, size_t *max_possible_size);
- 
-   // Given a valid file descriptor returns mmaped memory for size and offset
-   static bool MemoryMapFileDesc(FileDesc fdesc, size_t fsize, size_t foffset,
-diff --git a/rocclr/os/os_posix.cpp b/rocclr/os/os_posix.cpp
-index 739795e0cb19..659bbb54a253 100644
---- a/rocclr/os/os_posix.cpp
-+++ b/rocclr/os/os_posix.cpp
-@@ -789,7 +789,7 @@ bool Os::GetFileHandle(const char* fname, FileDesc* fd_ptr, size_t* sz_ptr) {
- }
- 
- bool amd::Os::FindFileNameFromAddress(const void* image, std::string* fname_ptr,
--                                      size_t* foffset_ptr) {
-+                                      size_t* foffset_ptr, size_t *maximum_possible_size) {
- 
-   // Get the list of mapped file list
-   bool ret_value = false;
-@@ -831,6 +831,7 @@ bool amd::Os::FindFileNameFromAddress(const void* image, std::string* fname_ptr,
- 
-       *fname_ptr = uri_file_path;
-       *foffset_ptr = offset + address - low_address;
-+      *maximum_possible_size = high_address - address + 1;
-       ret_value = true;
-       break;
-     }
-diff --git a/rocclr/os/os_win32.cpp b/rocclr/os/os_win32.cpp
-index 3923ec37dfc5..6fca0d9f4ccc 100644
---- a/rocclr/os/os_win32.cpp
-+++ b/rocclr/os/os_win32.cpp
-@@ -936,7 +936,7 @@ bool Os::MemoryMapFileTruncated(const char* fname, const void** mmap_ptr, size_t
-   return true;
- }
- 
--bool Os::FindFileNameFromAddress(const void* image, std::string* fname_ptr, size_t* foffset_ptr) {
-+bool Os::FindFileNameFromAddress(const void* image, std::string* fname_ptr, size_t* foffset_ptr, size_t *maximum_possible_size) {
-   // TODO: Implementation on windows side pending.
-   return false;
- }
--- 
-2.47.0
-
diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
index a939ad41c627..42222fc186c2 100644
--- a/pkgs/development/rocm-modules/6/clr/default.nix
+++ b/pkgs/development/rocm-modules/6/clr/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   callPackage,
   fetchFromGitHub,
+  fetchpatch,
   rocmUpdateScript,
   makeWrapper,
   cmake,
@@ -123,29 +124,33 @@ stdenv.mkDerivation (finalAttrs: {
   # TODO: rebase patches
   patches = [
     ./cmake-find-x11-libgl.patch
-    ./0001-handle-v1-of-compressed-fatbins.patch # https://github.com/ROCm/clr/issues/99
-    # ./fix-null-stream-sync-perf.patch # https://github.com/ROCm/clr/issues/78
-    # (fetchpatch {
-    #   name = "add-missing-operators.patch";
-    #   url = "https://github.com/ROCm/clr/commit/86bd518981b364c138f9901b28a529899d8654f3.patch";
-    #   hash = "sha256-lbswri+zKLxif0hPp4aeJDeVfadhWZz4z+m+G2XcCPI=";
-    # })
-    # (fetchpatch {
-    #   name = "static-functions.patch";
-    #   url = "https://github.com/ROCm/clr/commit/77c581a3ebd47b5e2908973b70adea66891159ee.patch";
-    #   hash = "sha256-auBedbd7rghlKav7A9V6l64J7VmtE9GizIdi5gWj+fs=";
-    # })
 
-    # (fetchpatch {
-    #   name = "extend-hip-isa-compatibility-check.patch";
-    #   url = "https://salsa.debian.org/rocm-team/rocm-hipamd/-/raw/d6d20142c37e1dff820950b16ff8f0523241d935/debian/patches/0026-extend-hip-isa-compatibility-check.patch";
-    #   hash = "sha256-eG0ALZZQLRzD7zJueJFhi2emontmYy6xx8Rsm346nQI=";
-    # })
-    # (fetchpatch {
-    #   name = "improve-rocclr-isa-compatibility-check.patch";
-    #   url = "https://salsa.debian.org/rocm-team/rocm-hipamd/-/raw/d6d20142c37e1dff820950b16ff8f0523241d935/debian/patches/0025-improve-rocclr-isa-compatibility-check.patch";
-    #   hash = "sha256-8eowuRiOAdd9ucKv4Eg9FPU7c6367H3eP3fRAGfXc6Y=";
-    # })
+    (fetchpatch {
+      # Fix handling of old fatbin version https://github.com/ROCm/clr/issues/99
+      sha256 = "sha256-CK/QwgWJQEruiG4DqetF9YM0VEWpSiUMxAf1gGdJkuA=";
+      url = "https://src.fedoraproject.org/rpms/rocclr/raw/rawhide/f/0001-handle-v1-of-compressed-fatbins.patch";
+    })
+    (fetchpatch {
+      # improve rocclr isa compatibility check
+      sha256 = "sha256-wUrhpYN68AbEXeFU5f366C6peqHyq25kujJXY/bBJMs=";
+      url = "https://github.com/GZGavinZhao/clr/commit/22c17a0ac09c6b77866febf366591f669a1ed133.patch";
+    })
+    (fetchpatch {
+      # [PATCH] Improve hipamd compat check
+      sha256 = "sha256-uZQ8rMrWH61CCbxwLqQGggDmXFmYTi6x8OcgYPrZRC8=";
+      url = "https://github.com/GZGavinZhao/clr/commit/63c6ee630966744d4199fdfb854e98d2da9e1122.patch";
+    })
+    (fetchpatch {
+      # [PATCH] SWDEV-504340 - Move cast of cl_mem inside the condition
+      # Fixes crash due to UB in KernelBlitManager::setArgument
+      sha256 = "sha256-nL4CZ7EOXqsTVUtYhuu9DLOMpnMeMRUhkhylEQLTg9I=";
+      url = "https://github.com/ROCm/clr/commit/fa63919a6339ea2a61111981ba2362c97fbdf743.patch";
+    })
+    (fetchpatch {
+      # [PATCH] SWDEV-507104 - Removes alignment requirement for Semaphore class to resolve runtime misaligned memory issues
+      sha256 = "sha256-nStJ22B/CM0fzQTvYjbHDbQt0GlE8DXxVK+UDU9BAx4=";
+      url = "https://github.com/ROCm/clr/commit/21d764518363d74187deaef2e66c1a127bc5aa64.patch";
+    })
   ];
 
   postPatch = ''
diff --git a/pkgs/development/rocm-modules/6/hipblaslt/default.nix b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
index 407cbbb9b9b9..417c1a75d84e 100644
--- a/pkgs/development/rocm-modules/6/hipblaslt/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblaslt/default.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation (
     requiredSystemFeatures = [ "big-parallel" ];
 
     patches = [
+      # TensileCreateExtOpLibraries build failure https://github.com/ROCm/hipBLASLt/issues/1571
       ./ext-op-first.diff
     ];
 
diff --git a/pkgs/development/rocm-modules/6/llvm/default.nix b/pkgs/development/rocm-modules/6/llvm/default.nix
index 68ee0bdffb11..efe185151882 100644
--- a/pkgs/development/rocm-modules/6/llvm/default.nix
+++ b/pkgs/development/rocm-modules/6/llvm/default.nix
@@ -309,7 +309,13 @@ rec {
           pname = "${old.pname}-rocm";
           patches = filteredPatches ++ [
             ./clang-bodge-ignore-systemwide-incls.diff
-            ./clang-log-jobs.diff # FIXME: rebase for 20+?
+            ./clang-log-jobs.diff
+            (fetchpatch {
+              # [ClangOffloadBundler]: Add GetBundleIDsInFile to OffloadBundler
+              sha256 = "sha256-G/mzUdFfrJ2bLJgo4+mBcR6Ox7xGhWu5X+XxT4kH2c8=";
+              url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/6d296f879b0fed830c54b2a9d26240da86c8bb3a.patch";
+              relative = "clang";
+            })
             # FIXME: if llvm was overrideable properly this wouldn't be needed
             (substituteAll {
               src = ./clang-at-least-16-LLVMgold-path.patch;
diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
index 9ef135ca3476..abe3928f9158 100644
--- a/pkgs/development/rocm-modules/6/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/6/rocblas/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rocmUpdateScript,
   cmake,
   rocm-cmake,
@@ -170,12 +171,11 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.amdgpu_targets = gpuTargets';
 
   patches = [
-    # (fetchpatch {
-    #   name = "Extend-rocBLAS-HIP-ISA-compatibility.patch";
-    #   url = "https://github.com/GZGavinZhao/rocBLAS/commit/89b75ff9cc731f71f370fad90517395e117b03bb.patch";
-    #   hash = "sha256-W/ohOOyNCcYYLOiQlPzsrTlNtCBdJpKVxO8s+4G7sjo=";
-    # })
-    # ./offload-compress.diff
+    (fetchpatch {
+      name = "Extend-rocBLAS-HIP-ISA-compatibility.patch";
+      url = "https://github.com/GZGavinZhao/rocBLAS/commit/89b75ff9cc731f71f370fad90517395e117b03bb.patch";
+      hash = "sha256-W/ohOOyNCcYYLOiQlPzsrTlNtCBdJpKVxO8s+4G7sjo=";
+    })
   ];
 
   # Pass $NIX_BUILD_CORES to Tensile
diff --git a/pkgs/development/rocm-modules/6/rocblas/offload-compress.diff b/pkgs/development/rocm-modules/6/rocblas/offload-compress.diff
deleted file mode 100644
index c651eab199cd..000000000000
--- a/pkgs/development/rocm-modules/6/rocblas/offload-compress.diff
+++ /dev/null
@@ -1,68 +0,0 @@
-diff --git a/cmake/build-options.cmake b/cmake/build-options.cmake
-index 379f8d889..e9de46914 100644
---- a/cmake/build-options.cmake
-+++ b/cmake/build-options.cmake
-@@ -27,6 +27,8 @@
- # presented in the superbuild GUI, but then passed into the ExternalProject as -D
- # parameters, which would already define them.
- 
-+include(CheckCXXCompilerFlag)
-+
- option( BUILD_VERBOSE "Output additional build information" OFF )
- 
- # BUILD_SHARED_LIBS is a cmake built-in; we make it an explicit option such that it shows in cmake-gui
-@@ -46,6 +48,15 @@ endif()
- # this file is intended to be loaded by toolchain or early as sets global compiler flags
- # rocm-cmake checks will throw warnings if set later as cmake watchers installed
- 
-+
-+option(BUILD_OFFLOAD_COMPRESS "Build rocBLAS with offload compression" ON)
-+if (BUILD_OFFLOAD_COMPRESS)
-+  check_cxx_compiler_flag("--offload-compress" CXX_COMPILER_SUPPORTS_OFFLOAD_COMPRESS)
-+  if (NOT CXX_COMPILER_SUPPORTS_OFFLOAD_COMPRESS)
-+    message( STATUS "WARNING: BUILD_OFFLOAD_COMPRESS=ON but flag not supported by compiler. Ignoring option." )
-+  endif()
-+endif()
-+
- # FOR OPTIONAL CODE COVERAGE
- option(BUILD_CODE_COVERAGE "Build rocBLAS with code coverage enabled" OFF)
- 
-diff --git a/library/CMakeLists.txt b/library/CMakeLists.txt
-index 2e94e19ea..161a443e0 100644
---- a/library/CMakeLists.txt
-+++ b/library/CMakeLists.txt
-@@ -71,6 +71,10 @@ function( rocblas_library_settings lib_target_ )
-   set_target_properties( ${lib_target_} PROPERTIES CXX_EXTENSIONS NO )
-   set_target_properties( ${lib_target_} PROPERTIES RUNTIME_OUTPUT_DIRECTORY "${PROJECT_BINARY_DIR}/staging" )
- 
-+  if(BUILD_OFFLOAD_COMPRESS AND CXX_COMPILER_SUPPORTS_OFFLOAD_COMPRESS)
-+    set_target_properties( ${lib_target_} PROPERTIES COMPILE_FLAGS "--offload-compress" )
-+  endif()
-+
-   target_link_libraries( ${lib_target_} INTERFACE hip::host )
-   if (WIN32)
-     target_link_libraries( ${lib_target_} PRIVATE hip::device )
-diff --git a/rmake.py b/rmake.py
-index 45335278f..f1f8561b0 100755
---- a/rmake.py
-+++ b/rmake.py
-@@ -133,6 +133,9 @@ def parse_args():
-     experimental_opts.add_argument(     '--no-msgpack', dest='tensile_msgpack_backend', required=False, default=True, action='store_false',
-                         help='Build Tensile backend not to use MessagePack and so use YAML (optional)')
- 
-+    general_opts.add_argument( '--no-offload-compress', dest='no_offload_compress', required=False, default=False, action='store_true',
-+                        help='Do not apply offload compression.')
-+
-     general_opts.add_argument( '-r', '--relocatable', required=False, default=False, action='store_true',
-                         help='Linux only: Add RUNPATH (based on ROCM_RPATH) and remove ldconf entry.')
- 
-@@ -399,6 +402,9 @@ def config_cmd():
-     if args.address_sanitizer:
-         cmake_options.append(f"-DBUILD_ADDRESS_SANITIZER=ON")
- 
-+    if args.no_offload_compress:
-+        cmake_options.append(f"-DBUILD_OFFLOAD_COMPRESS=OFF")
-+
-     # clean
-     delete_dir(build_path)
- 
diff --git a/pkgs/development/rocm-modules/6/rocblas/offload-compress.py b/pkgs/development/rocm-modules/6/rocblas/offload-compress.py
deleted file mode 100644
index 48a3bf261778..000000000000
--- a/pkgs/development/rocm-modules/6/rocblas/offload-compress.py
+++ /dev/null
@@ -1,85 +0,0 @@
-# Compress standalone hsaco/co files the way clang-offload-bundler does
-# https://clang.llvm.org/docs/ClangOffloadBundler.html#compression-and-decompression
-import zstandard as zstd
-import struct
-import hashlib
-import os
-import argparse
-import glob
-
-# Constants
-MAGIC_NUMBER = b'CCOB'
-VERSION = 2
-COMPRESSION_METHOD_ZSTD = 1  # Assuming 1 represents zstd in the LLVM compression enumeration
-
-def calculate_md5(data):
-    return hashlib.md5(data).digest()[:8]  # 64-bit truncated MD5 hash
-
-# struct __ClangOffloadBundleCompressedHeader {
-#   const char magic[kOffloadBundleCompressedMagicStrSize - 1];
-#   uint16_t versionNumber;
-#   uint16_t compressionMethod;
-#   uint32_t totalSize;
-#   uint32_t uncompressedBinarySize;
-#   uint64_t Hash;
-#   const char compressedBinarydesc[1];
-# };
-
-def compress_file(input_file):
-    # Read the input file
-    with open(input_file, 'rb') as f:
-        uncompressed_data = f.read()
-
-    if uncompressed_data[0:len(MAGIC_NUMBER)] == MAGIC_NUMBER:
-        print(f"{input_file} already compressed, skipping")
-        return
-
-    # Compress the data
-    cctx = zstd.ZstdCompressor()
-    compressed_data = cctx.compress(uncompressed_data)
-
-    # Calculate hash
-    hash_value = calculate_md5(uncompressed_data)
-
-    # Create header
-    header = struct.pack('@4sHHII8s',
-                         MAGIC_NUMBER,
-                         VERSION,
-                         COMPRESSION_METHOD_ZSTD,
-                         len(compressed_data) + 24,  # Total file size (header + compressed data)
-                         len(uncompressed_data),
-                         hash_value)
-
-    # Write compressed file
-    with open(input_file, 'wb') as f:
-        f.write(header)
-        f.write(compressed_data)
-
-def process_directory(directory):
-    # Get all .hsaco and .co files in the directory
-    files_to_compress = list(glob.glob(os.path.join(directory, '**', '*.hsaco'), recursive=True) + glob.glob(os.path.join(directory, '**', '*.co'), recursive=True))
-
-    successes = 0
-    for file in files_to_compress:
-        try:
-            compress_file(file)
-            print(f"Compressed: {file}")
-            successes += 1
-        except Exception as e:
-            print(f"Error compressing {file}: {str(e)}")
-
-    print(f"Compression complete. Compressed {successes: 5d} / {len(files_to_compress): 5d}")
-
-def main():
-    parser = argparse.ArgumentParser(description="Compress .hsaco and .co files in a directory using zstd.")
-    parser.add_argument("directory", help="Directory containing files to compress")
-    args = parser.parse_args()
-
-    if not os.path.isdir(args.directory):
-        print(f"Error: {args.directory} is not a valid directory")
-        return
-
-    process_directory(args.directory)
-
-if __name__ == '__main__':
-    main()
diff --git a/pkgs/development/rocm-modules/6/rocm-comgr/default.nix b/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
index ca9be81e85eb..64f4f8505311 100644
--- a/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   cmake,
   python3,
   rocm-merged-llvm,
@@ -27,6 +28,21 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/amd/comgr";
 
+  patches = [
+    # [Comgr] Extend ISA compatibility
+    (fetchpatch {
+      sha256 = "sha256-dgow0kwSWM1TnkqWOZDRQrh5nuF8p5jbYyOLCpQsH4k=";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/a439e4f37ce71de48d4a979594276e3be0e6278f.patch";
+      relative = "amd/comgr";
+    })
+    #[Comgr] Extend ISA compatibility for CCOB
+    (fetchpatch {
+      sha256 = "sha256-6Rwz12Lk4R2JK3olii3cr2Zd0ZLYe7VSpK1YRCOsJWY=";
+      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/2d8c459a4d4c0567a7a275b4b54560d88e5c6919.patch";
+      relative = "amd/comgr";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     python3
diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
index 52635ed32e51..bfccdd0c2a97 100644
--- a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rocmUpdateScript,
   pkg-config,
   cmake,
@@ -81,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-A7VhPR3eSsmjq2cTBSjBIz9i//WiNjoXm0EsRKtF+ns=";
     })
     ./remove-hsa-aqlprofile-dep.patch
-    ./ub.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/ub.patch b/pkgs/development/rocm-modules/6/rocm-runtime/ub.patch
deleted file mode 100644
index 9427c76f8eae..000000000000
--- a/pkgs/development/rocm-modules/6/rocm-runtime/ub.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-commit 56ad93a08c185cd43f925488ee5295149cce4d9d
-Author: Luna Nova <git@lunnova.dev>
-Date:   Mon Dec 30 11:58:30 2024 -0800
-
-    kfd_ioctl: cast to unsigned before << 31 to avoid UB
-
-diff --git a/libhsakmt/include/hsakmt/linux/kfd_ioctl.h b/libhsakmt/include/hsakmt/linux/kfd_ioctl.h
-index e132cedf..ab15e69f 100644
---- a/libhsakmt/include/hsakmt/linux/kfd_ioctl.h
-+++ b/libhsakmt/include/hsakmt/linux/kfd_ioctl.h
-@@ -1026,7 +1026,7 @@ struct kfd_ioctl_acquire_vm_args {
- #define KFD_IOC_ALLOC_MEM_FLAGS_DOORBELL	(1 << 3)
- #define KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP	(1 << 4)
- /* Allocation flags: attributes/access options */
--#define KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE	(1 << 31)
-+#define KFD_IOC_ALLOC_MEM_FLAGS_WRITABLE	(1U << 31U)
- #define KFD_IOC_ALLOC_MEM_FLAGS_EXECUTABLE	(1 << 30)
- #define KFD_IOC_ALLOC_MEM_FLAGS_PUBLIC		(1 << 29)
- #define KFD_IOC_ALLOC_MEM_FLAGS_NO_SUBSTITUTE	(1 << 28)
-commit 967f8c11b702fa769e0f95052f7b37a357b215f2
-Author: Luna Nova <git@lunnova.dev>
-Date:   Mon Dec 30 15:32:49 2024 -0800
-
-    topology: fix signed integer overflow due to << 31
-
-diff --git a/libhsakmt/src/topology.c b/libhsakmt/src/topology.c
-index 9990286a..d3b54d11 100644
---- a/libhsakmt/src/topology.c
-+++ b/libhsakmt/src/topology.c
-@@ -460,7 +460,7 @@ static void cpumap_to_cpu_ci(char *shared_cpu_map,
- 			     struct proc_cpuinfo *cpuinfo,
- 			     HsaCacheProperties *this_cache)
- {
--	int num_hexs, bit;
-+	unsigned int num_hexs, bit;
- 	uint32_t proc, apicid, mask;
- 	char *ch_ptr;
- 
-@@ -473,7 +473,7 @@ static void cpumap_to_cpu_ci(char *shared_cpu_map,
- 	while (num_hexs-- > 0) {
- 		mask = strtol(ch_ptr, NULL, 16); /* each X */
- 		for (bit = 0; bit < 32; bit++) {
--			if (!((1 << bit) & mask))
-+			if (!((1U << bit) & mask))
- 				continue;
- 			proc = num_hexs * 32 + bit;
- 			apicid = cpuinfo[proc].apicid;
-commit 8524c5b6af087ba29999119245effc4dc94f1584
-Author: Luna Nova <git@lunnova.dev>
-Date:   Mon Dec 30 15:34:05 2024 -0800
-
-    queues: fix signed integer overflow due to << 31
-
-diff --git a/libhsakmt/src/queues.c b/libhsakmt/src/queues.c
-index de37f8b9..d2aaa7b6 100644
---- a/libhsakmt/src/queues.c
-+++ b/libhsakmt/src/queues.c
-@@ -663,7 +663,7 @@ HSAKMT_STATUS HSAKMTAPI hsaKmtCreateQueueExt(HSAuint32 NodeId,
- 		/* cu_mask_count counts bits. It must be multiple of 32 */
- 		q->cu_mask_count = ALIGN_UP_32(cu_num, 32);
- 		for (i = 0; i < cu_num; i++)
--			q->cu_mask[i/32] |= (1 << (i % 32));
-+			q->cu_mask[i/32] |= (1U << (i % 32));
- 	}
- 
- 	struct kfd_ioctl_create_queue_args args = {0};
diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
index cdf6e9b2c673..6a093358f11d 100644
--- a/pkgs/development/rocm-modules/6/tensile/default.nix
+++ b/pkgs/development/rocm-modules/6/tensile/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rocmUpdateScript,
   buildPythonPackage,
   pytestCheckHook,
@@ -83,6 +84,11 @@ buildPythonPackage rec {
 
   patches =
     (lib.optional (!isTensileLite) ./tensile-6.3.0-create-library-dont-copy-twice.diff)
+    ++ (lib.optional (!isTensileLite) (fetchpatch {
+      # [PATCH] Extend Tensile HIP ISA compatibility
+      sha256 = "sha256-d+fVf/vz+sxGqJ96vuxe0jRMgbC5K6j5FQ5SJ1e3Sl8=";
+      url = "https://github.com/GZGavinZhao/Tensile/commit/855cb15839849addb0816a6dde45772034a3e41f.patch";
+    }))
     ++ (lib.optional isTensileLite ./tensile-create-library-dont-copy-twice.diff)
     ++ (lib.optional isTensileLite ./gen_assembly-venv-err-handling.diff)
     ++ (lib.optional isTensileLite ./log-fallback.diff);
