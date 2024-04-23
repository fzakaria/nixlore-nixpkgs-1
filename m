From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/71] firestarter: switch to cuda-redist
Date: Tue, 23 Apr 2024 03:55:16 +0000
Message-ID: <306172.patch.1016b95cab5c@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/1016b95cab5c2ffb859a98e886508d43c2491f51
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/firestarter/default.nix | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
index 6e8bdc1c2900..c4d1c40a7dc1 100644
--- a/pkgs/applications/misc/firestarter/default.nix
+++ b/pkgs/applications/misc/firestarter/default.nix
@@ -1,4 +1,5 @@
-{ stdenv
+{ config
+, stdenv
 , lib
 , fetchFromGitHub
 , fetchzip
@@ -9,14 +10,14 @@
 , git
 , pkg-config
 , cudaPackages ? {}
-, withCuda ? false
+, withCuda ? config.cudaSupport
 }:
 
 let
   inherit (lib.lists) optionals;
   inherit (lib.strings) cmakeBool cmakeFeature optionalString;
   inherit (lib.versions) majorMinor;
-  inherit (cudaPackages) cudatoolkit;
+  inherit (cudaPackages) cuda_cudart cuda_nvcc cudaOlder libcublas libcurand;
 
   hwloc = stdenv.mkDerivation (finalAttrs: {
     pname = "hwloc";
@@ -69,18 +70,14 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     git
     pkg-config
-  ] ++ optionals withCuda [
-    autoAddDriverRunpath
-  ];
+  ] ++ optionals withCuda [ autoAddDriverRunpath cuda_nvcc ];
 
-  buildInputs = [ hwloc ] ++ (if withCuda then
-    [ glibc_multi cudatoolkit ]
-  else
-    [ glibc.static ]);
+  buildInputs =
+    [ hwloc ]
+    ++ optionals (!withCuda) [ glibc.static ]
+    ++ optionals withCuda [ glibc_multi cuda_cudart libcublas libcurand ];
 
-  NIX_LDFLAGS = optionals withCuda [
-    "-L${cudatoolkit}/lib/stubs"
-  ];
+  cudaEnableCmakeFindCudaToolkitSupport = withCuda;
 
   cmakeFlags = [
     (cmakeBool "FIRESTARTER_BUILD_HWLOC" false)
@@ -98,7 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = with lib; {
-    broken = (stdenv.isLinux && stdenv.isAarch64);
+    broken =
+      (stdenv.isLinux && stdenv.isAarch64) ||
+      # Depends on CUDA redistributables, only available from 11.4.
+      (withCuda && cudaOlder "11.4");
     homepage = "https://tu-dresden.de/zih/forschung/projekte/firestarter";
     description = "Processor Stress Test Utility";
     platforms = platforms.linux;
