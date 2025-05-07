From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages_11_0.cudnn-frontend: mark unsupported, prevent eval error
Date: Wed, 07 May 2025 16:30:13 +0000
Message-ID: <404973.patch.eec8903639b0@nixpkgs.nixlore.dev>
In-Reply-To: <404973@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973/commits/eec8903639b0d80304eff9fd4c3d39b5398d79ee
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/404686 we add packages/ unconditionally
---
 .../packages/cudnn-frontend/package.nix          | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
index 07af94f4e927..22b895f7658e 100644
--- a/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
+++ b/pkgs/development/cuda-modules/packages/cudnn-frontend/package.nix
@@ -2,13 +2,18 @@
   autoAddDriverRunpath,
   catch2_3,
   cmake,
-  cudaPackages,
   fetchFromGitHub,
   gitUpdater,
   lib,
   ninja,
   nlohmann_json,
   stdenv,
+  cuda_cccl ? null,
+  cuda_cudart ? null,
+  cuda_nvcc ? null,
+  cuda_nvrtc ? null,
+  cudnn ? null,
+  libcublas ? null,
 }:
 let
   inherit (lib.lists) optionals;
@@ -17,14 +22,6 @@ let
     cmakeFeature
     optionalString
     ;
-  inherit (cudaPackages)
-    cuda_cccl
-    cuda_cudart
-    cuda_nvcc
-    cuda_nvrtc
-    cudnn
-    libcublas
-    ;
 in
 
 # TODO(@connorbaker): This should be a hybrid C++/Python package.
@@ -125,6 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "A c++ wrapper for the cudnn backend API";
     homepage = "https://github.com/NVIDIA/cudnn-frontend";
     license = lib.licenses.mit;
+    badPlatforms = optionals (cudnn == null) finalAttrs.meta.platforms;
     platforms = [
       "aarch64-linux"
       "x86_64-linux"
