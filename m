From: "Conroy Cheers" <cheers.conroy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: add autoAddCudaCompatRunpath on Jetson
Date: Thu, 21 Nov 2024 01:41:49 +0000
Message-ID: <357738.patch.ad5e8b7600e2@nixpkgs.nixlore.dev>
In-Reply-To: <357738@nixpkgs.nixlore.dev>
References: <357738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357738/commits/ad5e8b7600e228f4180d39313271d0ee6d188448
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/onnxruntime/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index 90ee4580532f..9b5ed2ae9b4c 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -81,7 +81,7 @@ let
     hash = "sha256-9oORW0YlQ6SphqfbjcYb0dTlHc+1gzy9quH/Lj6By8Q=";
   };
 
-   cutlass = fetchFromGitHub {
+  cutlass = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "cutlass";
     tag = "v3.5.1";
@@ -95,8 +95,8 @@ let
     hash = "sha256-YJdZ0cMtUncH5Z6TtAWBH0xtAIu2UcbjnVcCM4tfg20=";
   };
 
+  isCudaJetson = cudaSupport && cudaPackages.cudaFlags.isJetsonBuild;
 in
-
 effectiveStdenv.mkDerivation rec {
   pname = "onnxruntime";
   inherit src version;
@@ -128,6 +128,8 @@ effectiveStdenv.mkDerivation rec {
   ]) ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
     cudaPackages.cudnn-frontend
+  ] ++ lib.optionals isCudaJetson [
+    cudaPackages.autoAddCudaCompatRunpath
   ];
 
   buildInputs = [
