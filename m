From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.openai-triton: 2.0.0 -> 2.1.0
Date: Wed, 06 Dec 2023 08:39:48 +0000
Message-ID: <272433.patch.03f985294fd9@nixpkgs.nixlore.dev>
In-Reply-To: <272433@nixpkgs.nixlore.dev>
References: <272433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272433/commits/03f985294fd9850334b04aa28e5557df9c55b506
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openai/triton/releases/tag/v2.1.0
---
 .../0000-dont-download-ptxas.patch            | 38 +++++++++++++++----
 .../python-modules/openai-triton/default.nix  | 17 +++++----
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 40 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch b/pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch
index 5038a5ba52e0..77e6052b5894 100644
--- a/pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch
+++ b/pkgs/development/python-modules/openai-triton/0000-dont-download-ptxas.patch
@@ -1,19 +1,38 @@
+From 01b35d5f78301b1201db2a4db07f9b4747ab4179 Mon Sep 17 00:00:00 2001
+From: Gaetan Lepage <gaetan@glepage.com>
+Date: Wed, 6 Dec 2023 09:05:01 +0100
+Subject: [PATCH] foo
+
+---
+ python/setup.py | 31 -------------------------------
+ 1 file changed, 31 deletions(-)
+
 diff --git a/python/setup.py b/python/setup.py
-index 2ac3accd2..f26161c72 100644
+index 69479ceb1..55363e91e 100644
 --- a/python/setup.py
 +++ b/python/setup.py
-@@ -101,25 +101,6 @@ def get_thirdparty_packages(triton_cache_path):
+@@ -121,35 +121,6 @@ def get_thirdparty_packages(triton_cache_path):
  # ---- package data ---
  
  
 -def download_and_copy_ptxas():
+-
 -    base_dir = os.path.dirname(__file__)
 -    src_path = "bin/ptxas"
--    url = "https://conda.anaconda.org/nvidia/label/cuda-12.0.0/linux-64/cuda-nvcc-12.0.76-0.tar.bz2"
+-    version = "12.1.105"
+-    url = f"https://conda.anaconda.org/nvidia/label/cuda-12.1.1/linux-64/cuda-nvcc-{version}-0.tar.bz2"
 -    dst_prefix = os.path.join(base_dir, "triton")
 -    dst_suffix = os.path.join("third_party", "cuda", src_path)
 -    dst_path = os.path.join(dst_prefix, dst_suffix)
--    if not os.path.exists(dst_path):
+-    is_linux = platform.system() == "Linux"
+-    download = False
+-    if is_linux:
+-        download = True
+-        if os.path.exists(dst_path):
+-            curr_version = subprocess.check_output([dst_path, "--version"]).decode("utf-8").strip()
+-            curr_version = re.search(r"V([.|\d]+)", curr_version).group(1)
+-            download = curr_version != version
+-    if download:
 -        print(f'downloading and extracting {url} ...')
 -        ftpstream = urllib.request.urlopen(url)
 -        file = tarfile.open(fileobj=ftpstream, mode="r|*")
@@ -27,13 +46,16 @@ index 2ac3accd2..f26161c72 100644
 -
  # ---- cmake extension ----
  
- 
-@@ -200,8 +181,6 @@ class CMakeBuild(build_ext):
-         subprocess.check_call(["cmake", "--build", "."] + build_args, cwd=self.build_temp)
+ class CMakeBuildPy(build_py):
+@@ -262,8 +233,6 @@ class CMakeBuild(build_ext):
+         subprocess.check_call(["cmake", "--build", "."] + build_args, cwd=cmake_dir)
  
  
 -download_and_copy_ptxas()
 -
+ 
  setup(
      name="triton",
-     version="2.0.0",
+-- 
+2.42.0
+
diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
index e1ac9cb4cef6..489a8d2d7270 100644
--- a/pkgs/development/python-modules/openai-triton/default.nix
+++ b/pkgs/development/python-modules/openai-triton/default.nix
@@ -3,7 +3,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , addOpenGLRunpath
-, pytestCheckHook
+, setuptools
 , pythonRelaxDepsHook
 , pkgsTargetTarget
 , cmake
@@ -34,18 +34,18 @@ let
   # pkgsTargetTarget maybe doesn't matter, because ptxas compiles programs to
   # be executed on the GPU.
   # Cf. https://nixos.org/manual/nixpkgs/unstable/#sec-cross-infra
-  ptxas = "${pkgsTargetTarget.cudaPackages.cuda_nvcc}/bin/ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)
+  ptxas = "${pkgsTargetTarget.cudaPackages_12_1.cuda_nvcc}/bin/ptxas"; # Make sure cudaPackages is the right version each update (See python/setup.py)
 in
 buildPythonPackage rec {
   pname = "triton";
-  version = "2.0.0";
-  format = "setuptools";
+  version = "2.1.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openai";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-9GZzugab+Pdt74Dj6zjlEzjj4BcJ69rzMJmqcVMxsKU=";
+    repo = "triton";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-8UTUwLH+SriiJnpejdrzz9qIquP2zBp1/uwLdHmv0XQ=";
   };
 
   patches = [
@@ -63,6 +63,7 @@ buildPythonPackage rec {
   ];
 
   nativeBuildInputs = [
+    setuptools
     pythonRelaxDepsHook
     # pytestCheckHook # Requires torch (circular dependency) and probably needs GPUs:
     cmake
@@ -111,7 +112,7 @@ buildPythonPackage rec {
       --replace "include(GoogleTest)" "find_package(GTest REQUIRED)"
   '' + lib.optionalString cudaSupport ''
     # Use our linker flags
-    substituteInPlace python/triton/compiler.py \
+    substituteInPlace python/triton/common/build.py \
       --replace '${oldStr}' '${newStr}'
   '';
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 029b74d824af..af7c9541bdb3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8552,7 +8552,7 @@ self: super: with self; {
 
   openai-triton = callPackage ../development/python-modules/openai-triton {
     llvm = pkgs.openai-triton-llvm;
-    cudaPackages = pkgs.cudaPackages_12_0;
+    cudaPackages = pkgs.cudaPackages_12_1;
   };
 
   openai-triton-cuda = self.openai-triton.override {
