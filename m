From: "conroy-cheers" <conroy@corncheese.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] vllm: add autoAddDriverRunpath
Date: Mon, 28 Oct 2024 03:32:07 +0000
Message-ID: <351805.patch.dc278468c8a3@nixpkgs.nixlore.dev>
In-Reply-To: <351805@nixpkgs.nixlore.dev>
References: <351805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351805/commits/dc278468c8a34dd081acb33084c051312dc9d8e8
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 85b977f90a5d..0bd6e99387b4 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -6,6 +6,7 @@
   pythonRelaxDepsHook,
   fetchFromGitHub,
   symlinkJoin,
+  autoAddDriverRunpath,
 
   # build system
   packaging,
@@ -97,6 +98,8 @@ let
 
   cpuSupport = !cudaSupport && !rocmSupport;
 
+  isCudaJetson = cudaSupport && cudaPackages.cudaFlags.isJetsonBuild;
+
   mergedCudaLibraries = with cudaPackages; [
     cuda_cudart # cuda_runtime.h, -lcudart
     cuda_cccl
@@ -161,8 +164,15 @@ buildPythonPackage rec {
     ninja
     pythonRelaxDepsHook
     which
-  ] ++ lib.optionals rocmSupport [ rocmPackages.hipcc ]
-  ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
+  ] ++ lib.optionals rocmSupport [
+    rocmPackages.hipcc
+  ] ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_nvcc
+    autoAddDriverRunpath
+  ] ++ lib.optionals isCudaJetson [
+    cudaPackages.autoAddCudaCompatRunpath
+  ];
+
 
   build-system = [
     packaging
