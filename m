From: "Conroy Cheers" <conroy@dromeda.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] vllm: jetson things
Date: Mon, 28 Oct 2024 03:32:01 +0000
Message-ID: <351805.patch.4ce7c8065dfc@nixpkgs.nixlore.dev>
In-Reply-To: <351805@nixpkgs.nixlore.dev>
References: <351805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351805/commits/4ce7c8065dfc18ef91d2bf6e5d4116e70a5f0698
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupy/default.nix |  4 ++++
 pkgs/development/python-modules/vllm/default.nix | 16 ++++++++++------
 2 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 27ebc7e13156..05bf4e15e1c5 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -19,6 +19,10 @@
 
 let
   inherit (cudaPackages) cudnn cutensor nccl;
+
+  # Some packages are not available on all platforms
+  cuda_nvprof = cudaPackages.nvprof or null;
+
   outpaths = with cudaPackages; [
       cuda_cccl # <nv/target>
       cuda_cudart
diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 14554fb8a733..408aa64e40c5 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -132,19 +132,23 @@ buildPythonPackage rec {
     ./0002-setup.py-nix-support-respect-cmakeFlags.patch
   ];
 
-  # Ignore the python version check because it hard-codes minor versions and
-  # lags behind `ray`'s python interpreter support
-  # Relax torch dependency manually because the nonstandard requirements format
-  # is not caught by pythonRelaxDeps
   postPatch = ''
+    # Ignore the python version check because it hard-codes minor versions and
+    # lags behind `ray`'s python interpreter support
     substituteInPlace CMakeLists.txt \
       --replace-fail \
         'set(PYTHON_SUPPORTED_VERSIONS' \
         'set(PYTHON_SUPPORTED_VERSIONS "${lib.versions.majorMinor python.version}"'
+
+    # Relax torch dependency manually because the nonstandard requirements format
+    # is not caught by pythonRelaxDeps
     substituteInPlace requirements*.txt pyproject.toml \
       --replace-warn 'torch==2.4.0' 'torch==${lib.getVersion torch}' \
-      --replace-warn 'torch == 2.4.0' 'torch == ${lib.getVersion torch}' \
-    
+      --replace-warn 'torch == 2.4.0' 'torch == ${lib.getVersion torch}'
+
+    # Use Gloo as Jetsons do not support NCCL.
+    substituteInPlace vllm/distributed/parallel_state.py \
+      --replace-fail '"nccl"' '"gloo"'
   '';
 
   nativeBuildInputs = [
