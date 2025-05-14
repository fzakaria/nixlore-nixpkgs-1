From: "mourogurt" <maxis1191@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.composable_kernel: Fix kernel compilation for gfx1010
Date: Wed, 14 May 2025 10:27:52 +0000
Message-ID: <406991.patch.3ca483fdd445@nixpkgs.nixlore.dev>
In-Reply-To: <406991@nixpkgs.nixlore.dev>
References: <406991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406991/commits/3ca483fdd445bdf748ef65658b5d13fe2ab81457
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

composable_kernel is broken on some RDNA1 architectures, so applying
some patches from https://github.com/GZGavinZhao/composable_kernel/tree/ck-rdna1
to make it workable.
---
 ...090b5b29d0eea3bbec0ee1b03a182894c831.patch |  33 +++++
 ...fcc9e25ab9828b9d34ce5d341a127ff8ea9e.patch |  39 ++++++
 ...2b6d4e6bea810aaa4c063bdaf5b8252acb1c.patch | 121 ++++++++++++++++++
 .../rocm-modules/6/composable_kernel/base.nix |  12 ++
 4 files changed, 205 insertions(+)
 create mode 100644 pkgs/development/rocm-modules/6/composable_kernel/3e23090b5b29d0eea3bbec0ee1b03a182894c831.patch
 create mode 100644 pkgs/development/rocm-modules/6/composable_kernel/5465fcc9e25ab9828b9d34ce5d341a127ff8ea9e.patch
 create mode 100644 pkgs/development/rocm-modules/6/composable_kernel/88952b6d4e6bea810aaa4c063bdaf5b8252acb1c.patch

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/3e23090b5b29d0eea3bbec0ee1b03a182894c831.patch b/pkgs/development/rocm-modules/6/composable_kernel/3e23090b5b29d0eea3bbec0ee1b03a182894c831.patch
new file mode 100644
index 000000000000..0f318c70fe9a
--- /dev/null
+++ b/pkgs/development/rocm-modules/6/composable_kernel/3e23090b5b29d0eea3bbec0ee1b03a182894c831.patch
@@ -0,0 +1,33 @@
+From 3e23090b5b29d0eea3bbec0ee1b03a182894c831 Mon Sep 17 00:00:00 2001
+From: Gavin Zhao <git@gzgz.dev>
+Date: Mon, 30 Dec 2024 12:04:51 -0500
+Subject: [PATCH] More RDNA1 changes
+
+Signed-off-by: Gavin Zhao <git@gzgz.dev>
+---
+ include/ck_tile/core/config.hpp | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/include/ck_tile/core/config.hpp b/include/ck_tile/core/config.hpp
+index a8bc27cdff..3d638491f6 100644
+--- a/include/ck_tile/core/config.hpp
++++ b/include/ck_tile/core/config.hpp
+@@ -10,6 +10,9 @@
+ #if defined(__gfx940__) || defined(__gfx941__) || defined(__gfx942__)
+ #define __gfx94__
+ #endif
++#if defined(__gfx1010__) || defined(__gfx1011__) || defined(__gfx1012__)
++#define __gfx101__
++#endif
+ #if defined(__gfx1030__) || defined(__gfx1031__) || defined(__gfx1032__) || \
+     defined(__gfx1034__) || defined(__gfx1035__) || defined(__gfx1036__)
+ #define __gfx103__
+@@ -177,7 +180,7 @@
+ #elif defined(__gfx803__) || defined(__gfx900__) || defined(__gfx906__) || \
+     defined(__gfx9__) // for GPU code
+ #define CK_TILE_BUFFER_RESOURCE_3RD_DWORD 0x00020000
+-#elif defined(__gfx103__) // for GPU code
++#elif defined(__gfx101__) || defined(__gfx103__) // for GPU code
+ #define CK_TILE_BUFFER_RESOURCE_3RD_DWORD 0x31014000
+ #elif defined(__gfx11__) || defined(__gfx12__) // for GPU code
+ #define CK_TILE_BUFFER_RESOURCE_3RD_DWORD 0x31004000
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/5465fcc9e25ab9828b9d34ce5d341a127ff8ea9e.patch b/pkgs/development/rocm-modules/6/composable_kernel/5465fcc9e25ab9828b9d34ce5d341a127ff8ea9e.patch
new file mode 100644
index 000000000000..ef13235b0f9b
--- /dev/null
+++ b/pkgs/development/rocm-modules/6/composable_kernel/5465fcc9e25ab9828b9d34ce5d341a127ff8ea9e.patch
@@ -0,0 +1,39 @@
+From 5465fcc9e25ab9828b9d34ce5d341a127ff8ea9e Mon Sep 17 00:00:00 2001
+From: Gavin Zhao <git@gzgz.dev>
+Date: Thu, 28 Nov 2024 11:56:12 -0500
+Subject: [PATCH] Allow compilation for RDNA1 (__gfx101__)
+
+Signed-off-by: Gavin Zhao <git@gzgz.dev>
+---
+ include/ck/ck.hpp | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/include/ck/ck.hpp b/include/ck/ck.hpp
+index 5f74d51a65..a369d7b7b7 100644
+--- a/include/ck/ck.hpp
++++ b/include/ck/ck.hpp
+@@ -78,7 +78,7 @@ CK_DECLARE_ENV_VAR_BOOL(CK_LOGGING)
+ #define CK_BUFFER_RESOURCE_3RD_DWORD -1
+ #elif defined(__gfx803__) || defined(__gfx900__) || defined(__gfx906__) || defined(__gfx9__)
+ #define CK_BUFFER_RESOURCE_3RD_DWORD 0x00020000
+-#elif defined(__gfx103__)
++#elif defined(__gfx101__) || defined(__gfx103__)
+ #define CK_BUFFER_RESOURCE_3RD_DWORD 0x31014000
+ #elif defined(__gfx11__) || defined(__gfx12__)
+ #define CK_BUFFER_RESOURCE_3RD_DWORD 0x31004000
+@@ -86,12 +86,12 @@ CK_DECLARE_ENV_VAR_BOOL(CK_LOGGING)
+ 
+ // FMA instruction
+ #ifndef __HIP_DEVICE_COMPILE__                   // for host code, define nothing
+-#elif defined(__gfx803__) || defined(__gfx900__) // for GPU code
+-#define CK_USE_AMD_V_MAC_F32
+-#elif defined(__gfx906__) || defined(__gfx9__) || defined(__gfx103__) // for GPU code
++#elif defined(__gfx906__) || defined(__gfx9__) || defined(__gfx103__) || defined(__gfx1011__) || defined(__gfx1012__) // for GPU code
+ #define CK_USE_AMD_V_FMAC_F32
+ #define CK_USE_AMD_V_DOT2_F32_F16
+ #define CK_USE_AMD_V_DOT4_I32_I8
++#elif defined(__gfx803__) || defined(__gfx900__) || defined(__gfx101__) // for GPU code
++#define CK_USE_AMD_V_MAC_F32
+ #elif defined(__gfx11__) || defined(__gfx12__)
+ #define CK_USE_AMD_V_FMAC_F32
+ #define CK_USE_AMD_V_DOT2_F32_F16
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/88952b6d4e6bea810aaa4c063bdaf5b8252acb1c.patch b/pkgs/development/rocm-modules/6/composable_kernel/88952b6d4e6bea810aaa4c063bdaf5b8252acb1c.patch
new file mode 100644
index 000000000000..ee891adaa074
--- /dev/null
+++ b/pkgs/development/rocm-modules/6/composable_kernel/88952b6d4e6bea810aaa4c063bdaf5b8252acb1c.patch
@@ -0,0 +1,121 @@
+From 88952b6d4e6bea810aaa4c063bdaf5b8252acb1c Mon Sep 17 00:00:00 2001
+From: Gavin Zhao <git@gzgz.dev>
+Date: Fri, 17 Jan 2025 09:21:11 -0500
+Subject: [PATCH] Even more RDNA1 changes
+
+Signed-off-by: Gavin Zhao <git@gzgz.dev>
+---
+ .../gpu/device/impl/device_batched_gemm_multiple_d_dl.hpp       | 2 +-
+ .../gpu/device/impl/device_gemm_multiple_d_dl.hpp               | 2 +-
+ .../gpu/device/impl/device_grouped_conv_bwd_weight_dl.hpp       | 2 +-
+ .../device_grouped_conv_fwd_dl_multiple_d_nhwc_kyxc_nhwk.hpp    | 2 +-
+ .../device/impl/device_grouped_conv_fwd_dl_nhwc_kyxc_nhwk.hpp   | 2 +-
+ .../gpu/device/impl/device_grouped_gemm_multiple_d_dl.hpp       | 2 +-
+ include/ck/tensor_operation/gpu/grid/gridwise_gemm_dpp.hpp      | 2 +-
+ .../ck/tensor_operation/gpu/grid/gridwise_tensor_rearrange.hpp  | 2 +-
+ 8 files changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/include/ck/tensor_operation/gpu/device/impl/device_batched_gemm_multiple_d_dl.hpp b/include/ck/tensor_operation/gpu/device/impl/device_batched_gemm_multiple_d_dl.hpp
+index 1b487502f4..c63ff27bf9 100644
+--- a/include/ck/tensor_operation/gpu/device/impl/device_batched_gemm_multiple_d_dl.hpp
++++ b/include/ck/tensor_operation/gpu/device/impl/device_batched_gemm_multiple_d_dl.hpp
+@@ -71,7 +71,7 @@ __global__ void
+             const Block2CTileMap block_2_ctile_map)
+ {
+ #if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx908__) ||         \
+-    defined(__gfx90a__) || defined(__gfx94__) || defined(__gfx103__) || defined(__gfx11__) || \
++    defined(__gfx90a__) || defined(__gfx94__) || defined(__gfx101__) || defined(__gfx103__) || defined(__gfx11__) || \
+     defined(__gfx12__))
+ 
+     const index_t num_blocks_per_batch =
+diff --git a/include/ck/tensor_operation/gpu/device/impl/device_gemm_multiple_d_dl.hpp b/include/ck/tensor_operation/gpu/device/impl/device_gemm_multiple_d_dl.hpp
+index 811f1ae939..1d3a5d8342 100644
+--- a/include/ck/tensor_operation/gpu/device/impl/device_gemm_multiple_d_dl.hpp
++++ b/include/ck/tensor_operation/gpu/device/impl/device_gemm_multiple_d_dl.hpp
+@@ -51,7 +51,7 @@ __global__ void
+             const Block2CTileMap block_2_ctile_map)
+ {
+ #if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx908__) ||         \
+-    defined(__gfx90a__) || defined(__gfx94__) || defined(__gfx103__) || defined(__gfx11__) || \
++    defined(__gfx90a__) || defined(__gfx94__) || defined(__gfx101__) || defined(__gfx103__) || defined(__gfx11__) || \
+     defined(__gfx12__))
+ 
+     constexpr index_t shared_block_size =
+diff --git a/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_bwd_weight_dl.hpp b/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_bwd_weight_dl.hpp
+index 0b3f1a0255..3dd6b2f09e 100644
+--- a/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_bwd_weight_dl.hpp
++++ b/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_bwd_weight_dl.hpp
+@@ -48,7 +48,7 @@ __global__ void
+             const Block2CTileMap block_2_ctile_map,
+             const ComputePtrOffsetOfBatch compute_ptr_offset_of_batch)
+ {
+-#if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx103__) ||         \
++#if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx101__) || defined(__gfx103__) ||         \
+     defined(__gfx90a__) || defined(__gfx908__) || defined(__gfx94__) || defined(__gfx11__) || \
+     defined(__gfx12__))
+     const index_t num_blocks_per_batch =
+diff --git a/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_fwd_dl_multiple_d_nhwc_kyxc_nhwk.hpp b/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_fwd_dl_multiple_d_nhwc_kyxc_nhwk.hpp
+index 65b7b6cb7a..e29699185d 100644
+--- a/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_fwd_dl_multiple_d_nhwc_kyxc_nhwk.hpp
++++ b/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_fwd_dl_multiple_d_nhwc_kyxc_nhwk.hpp
+@@ -90,7 +90,7 @@ __global__ void
+             const Block2CTileMap block_2_ctile_map,
+             const ComputePtrOffsetOfBatch compute_ptr_offset_of_batch)
+ {
+-#if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx103__) ||         \
++#if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx101__) || defined(__gfx103__) ||         \
+     defined(__gfx90a__) || defined(__gfx908__) || defined(__gfx94__) || defined(__gfx11__) || \
+     defined(__gfx12__))
+     // offset base pointer for each work-group
+diff --git a/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_fwd_dl_nhwc_kyxc_nhwk.hpp b/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_fwd_dl_nhwc_kyxc_nhwk.hpp
+index 50e171e503..6467d5c878 100644
+--- a/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_fwd_dl_nhwc_kyxc_nhwk.hpp
++++ b/include/ck/tensor_operation/gpu/device/impl/device_grouped_conv_fwd_dl_nhwc_kyxc_nhwk.hpp
+@@ -106,7 +106,7 @@ __global__ void
+             const Block2CTileMap block_2_ctile_map,
+             const ComputePtrOffsetOfBatch compute_ptr_offset_of_batch)
+ {
+-#if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx103__) || \
++#if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx101__) || defined(__gfx103__) || \
+     defined(__gfx11__) || defined(__gfx12__))
+     // offset base pointer for each work-group
+     const index_t num_blocks_per_batch =
+diff --git a/include/ck/tensor_operation/gpu/device/impl/device_grouped_gemm_multiple_d_dl.hpp b/include/ck/tensor_operation/gpu/device/impl/device_grouped_gemm_multiple_d_dl.hpp
+index 060a16d1e2..ea58de2f29 100644
+--- a/include/ck/tensor_operation/gpu/device/impl/device_grouped_gemm_multiple_d_dl.hpp
++++ b/include/ck/tensor_operation/gpu/device/impl/device_grouped_gemm_multiple_d_dl.hpp
+@@ -40,7 +40,7 @@ __global__ void
+                                           const CDEElementwiseOperation cde_element_op)
+ {
+ #if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx908__) ||         \
+-    defined(__gfx90a__) || defined(__gfx103__) || defined(__gfx11__) || defined(__gfx94__) || \
++    defined(__gfx90a__) || defined(__gfx101__) || defined(__gfx103__) || defined(__gfx11__) || defined(__gfx94__) || \
+     defined(__gfx12__))
+     __shared__ char p_shared[GridwiseGemm::GetSharedMemoryNumberOfByte()];
+ 
+diff --git a/include/ck/tensor_operation/gpu/grid/gridwise_gemm_dpp.hpp b/include/ck/tensor_operation/gpu/grid/gridwise_gemm_dpp.hpp
+index b473d7cbf2..e92158222c 100644
+--- a/include/ck/tensor_operation/gpu/grid/gridwise_gemm_dpp.hpp
++++ b/include/ck/tensor_operation/gpu/grid/gridwise_gemm_dpp.hpp
+@@ -28,7 +28,7 @@ __global__ void
+ #endif
+         kernel_gemm_dpp(const typename GridwiseGemm::Argument karg)
+ {
+-#if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx103__) || defined(__gfx11__))
++#if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx101__) || defined(__gfx103__) || defined(__gfx11__))
+     __shared__ char p_shared[GridwiseGemm::GetSharedMemoryNumberOfByte()];
+ 
+     const auto a_grid_desc_ak0_m_ak1 = amd_wave_read_first_lane(
+diff --git a/include/ck/tensor_operation/gpu/grid/gridwise_tensor_rearrange.hpp b/include/ck/tensor_operation/gpu/grid/gridwise_tensor_rearrange.hpp
+index 1740749907..7a8faec2ce 100644
+--- a/include/ck/tensor_operation/gpu/grid/gridwise_tensor_rearrange.hpp
++++ b/include/ck/tensor_operation/gpu/grid/gridwise_tensor_rearrange.hpp
+@@ -36,7 +36,7 @@ __global__ void
+                                 const ComputePtrOffsetOfStridedBatch compute_ptr_offset_of_batch)
+ {
+ #if(!defined(__HIP_DEVICE_COMPILE__) || defined(__gfx906__) || defined(__gfx908__) ||         \
+-    defined(__gfx90a__) || defined(__gfx94__) || defined(__gfx103__) || defined(__gfx11__) || \
++    defined(__gfx90a__) || defined(__gfx94__) || defined(__gfx101__) || defined(__gfx103__) || defined(__gfx11__) || \
+     defined(__gfx12__))
+     GridwiseTensorRearrangeKernel::Run(in_grid_desc,
+                                        p_in_global,
diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
index 2ed9532ff3e5..2c851e1c8cef 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
@@ -21,6 +21,7 @@
       "gfx908"
       "gfx90a"
       "gfx942"
+      "gfx1010"
       "gfx1030"
       "gfx1100"
       "gfx1101"
@@ -29,6 +30,10 @@
   ),
 }:
 
+assert lib.warnIf (builtins.elem "gfx1010" gpuTargets)
+  "The current ROCm release does not support gfx1010 hardware and it's considered to be experimental"
+  true;
+
 stdenv.mkDerivation (finalAttrs: {
   preBuild = ''
     echo "This derivation isn't intended to be built directly and only exists to be overridden and built in chunks";
@@ -116,6 +121,13 @@ stdenv.mkDerivation (finalAttrs: {
       "-DGOOGLETEST_DIR=${gtest.src}" # Custom linker names
     ];
 
+  patches = [
+    # Required to gfx1010 support
+    ./5465fcc9e25ab9828b9d34ce5d341a127ff8ea9e.patch
+    ./3e23090b5b29d0eea3bbec0ee1b03a182894c831.patch
+    ./88952b6d4e6bea810aaa4c063bdaf5b8252acb1c.patch
+  ];
+
   # No flags to build selectively it seems...
   postPatch =
     # Reduce configure time by preventing thousands of clang-tidy targets being added
