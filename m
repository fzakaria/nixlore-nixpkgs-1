From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] rocmPackages.rccl: build with MSCCL++
Date: Wed, 09 Dec 2026 22:43:21 +0000
Message-ID: <600067.patch.b6b99a9ca770@nixpkgs.nixlore.dev>
In-Reply-To: <600067@nixpkgs.nixlore.dev>
References: <600067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600067/commits/b6b99a9ca77060fb9c73dab1a80fe77fdf95e4d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209224321.UZUdvwAVlalq2OYtcWXIBVTqm8VgPGUI4JYDJ1yeL9o@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../rocm-modules/7/rccl/default.nix           | 23 ++++++++++++++-----
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/rocm-modules/7/rccl/default.nix b/pkgs/development/rocm-modules/7/rccl/default.nix
index 213cb6672e9e..09ac9001b7df 100644
--- a/pkgs/development/rocm-modules/7/rccl/default.nix
+++ b/pkgs/development/rocm-modules/7/rccl/default.nix
@@ -9,7 +9,8 @@
   rocm-core,
   pkg-config,
   clr,
-  mscclpp,
+  gitMinimal,
+  numactl,
   perl,
   hipify,
   python3,
@@ -59,7 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "ROCm";
     repo = "rccl";
     tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-A1IQYIDWqu3JLiPQ70G52s1/0ZweQxFlgMUH81qJWmU=";
+    # ext-src/mscclpp and ext-src/json, built and statically linked by cmake/MSCCLPP.cmake
+    fetchSubmodules = true;
+    hash = "sha256-r0W4XHflm3SnfMZshZSrlycXXEjtnt+Xd3/4Azhigck=";
   };
 
   requiredSystemFeatures = [ "big-parallel" ]; # Very resource intensive LTO
@@ -72,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     hipify
     python3
     pkg-config
+    # cmake/MSCCLPP.cmake applies its patches to ext-src/mscclpp with `git apply`
+    gitMinimal
     autoPatchelfHook # ASAN doesn't add rpath without this
   ];
 
@@ -87,7 +92,9 @@ stdenv.mkDerivation (finalAttrs: {
     roctracer
     rocprofiler
     rocprofiler-register
-    mscclpp
+    # For the vendored MSCCL++
+    numactl
+    rdma-core
   ]
   ++ lib.optionals buildTests [
     chrpath
@@ -102,9 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-DROCM_VERSION=${rocm-core.ROCM_LIBPATCH_VERSION}"
     "-DBUILD_BFD=OFF" # Can't get it to detect bfd.h
     "-DENABLE_MSCCL_KERNEL=ON"
-    # FIXME: this is still running a download because if(NOT mscclpp_nccl_FOUND) is commented out T_T
-    "-DENABLE_MSCCLPP=OFF"
-    #"-DMSCCLPP_ROOT=${mscclpp}"
+    # Only built for gfx942/gfx950 (dropped with a warning otherwise), opt-in at runtime with RCCL_MSCCLPP_ENABLE=1
+    "-DENABLE_MSCCLPP=ON"
     # Manually define CMAKE_INSTALL_<DIR>
     # See: https://github.com/NixOS/nixpkgs/pull/197838
     "-DCMAKE_INSTALL_BINDIR=bin"
@@ -131,6 +137,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '${"\${HOST_OS_ID}"}' '"ubuntu"' \
       --replace-fail 'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIR})' \
       'target_include_directories(rccl PRIVATE ''${ROCM_SMI_INCLUDE_DIRS})'
+  ''
+  # Sub-project used to build the vendored MSCCL++; CMake 4 rejects a minimum below 3.5
+  + ''
+    substituteInPlace cmake/DownloadProject.CMakeLists.cmake.in \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.2)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
   postInstall =
