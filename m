From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.{torchaudio,torchvision,vllm}: use torch.stdenv
Date: Wed, 29 Jan 2025 17:56:09 +0000
Message-ID: <377785.patch.93d1e2517b8b@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785/commits/93d1e2517b8b01fcb1009808174524b16ceab287
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix   |  4 ++++
 .../python-modules/torchaudio/default.nix           |  2 ++
 .../python-modules/torchvision/default.nix          |  7 ++-----
 pkgs/development/python-modules/vllm/default.nix    | 13 ++++++-------
 4 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index f274f6873c9f..35500312a9e7 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -247,6 +247,8 @@ let
     echo
     echo "# Update using: unroll-src [version]"
   '';
+
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
 in
 buildPythonPackage rec {
   pname = "torch";
@@ -254,6 +256,8 @@ buildPythonPackage rec {
   version = "2.6.0";
   pyproject = true;
 
+  stdenv = stdenv';
+
   outputs = [
     "out" # output standard python package
     "dev" # output libtorch headers
diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 54331c3e9d2c..cf815f685435 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -79,6 +79,8 @@ buildPythonPackage rec {
   version = "2.6.0";
   pyproject = true;
 
+  stdenv = torch.stdenv;
+
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "audio";
diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index 54b40d997056..2167be82381f 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -27,7 +27,6 @@
 
 let
   inherit (torch) cudaCapabilities cudaPackages cudaSupport;
-  inherit (cudaPackages) backendStdenv;
 
   pname = "torchvision";
   version = "0.21.0";
@@ -35,6 +34,8 @@ in
 buildPythonPackage {
   inherit pname version;
 
+  stdenv = torch.stdenv;
+
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "vision";
@@ -75,11 +76,7 @@ buildPythonPackage {
       export TORCHVISION_INCLUDE="${libjpeg_turbo.dev}/include/"
       export TORCHVISION_LIBRARY="${libjpeg_turbo}/lib/"
     ''
-    # NOTE: We essentially override the compilers provided by stdenv because we don't have a hook
-    #   for cudaPackages to swap in compilers supported by NVCC.
     + lib.optionalString cudaSupport ''
-      export CC=${backendStdenv.cc}/bin/cc
-      export CXX=${backendStdenv.cc}/bin/c++
       export TORCH_CUDA_ARCH_LIST="${lib.concatStringsSep ";" cudaCapabilities}"
       export FORCE_CUDA=1
     '';
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 9261ba0ef101..36334cf33549 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -58,14 +58,12 @@
   depyf,
   opencv-python-headless,
 
-  config,
-
-  cudaSupport ? config.cudaSupport,
+  cudaSupport ? torch.cudaSupport,
   cudaPackages ? { },
-  rocmSupport ? config.rocmSupport,
+  rocmSupport ? torch.rocmSupport,
   rocmPackages ? { },
   gpuTargets ? [ ],
-}@args:
+}:
 
 let
   inherit (lib)
@@ -117,7 +115,7 @@ let
 
   cpuSupport = !cudaSupport && !rocmSupport;
 
-  # https://github.com/pytorch/pytorch/blob/v2.4.0/torch/utils/cpp_extension.py#L1953
+  # https://github.com/pytorch/pytorch/blob/v2.6.0/torch/utils/cpp_extension.py#L2046-L2048
   supportedTorchCudaCapabilities =
     let
       real = [
@@ -138,6 +136,7 @@ let
         "8.9"
         "9.0"
         "9.0a"
+        "10.0"
       ];
       ptx = lists.map (x: "${x}+PTX") real;
     in
@@ -200,7 +199,7 @@ buildPythonPackage rec {
   version = "0.7.3";
   pyproject = true;
 
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else args.stdenv;
+  stdenv = torch.stdenv;
 
   src = fetchFromGitHub {
     owner = "vllm-project";
