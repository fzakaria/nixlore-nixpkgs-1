From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mmcv: clean derivation
Date: Thu, 02 Jan 2025 11:22:50 +0000
Message-ID: <370193.patch.501e5ba9ceb0@nixpkgs.nixlore.dev>
In-Reply-To: <370193@nixpkgs.nixlore.dev>
References: <370193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370193/commits/501e5ba9ceb02d3209c2dc12df3df26ff00884a2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mmcv/default.nix           | 141 ++++++++++--------
 1 file changed, 75 insertions(+), 66 deletions(-)

diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
index ba3a72976f58..c86ea25b50c0 100644
--- a/pkgs/development/python-modules/mmcv/default.nix
+++ b/pkgs/development/python-modules/mmcv/default.nix
@@ -2,82 +2,56 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
-  pythonOlder,
-  torch,
-  torchvision,
-  opencv4,
-  yapf,
-  packaging,
-  pillow,
-  addict,
+
+  # nativeBuildInputs
   ninja,
   which,
+
+  # buildInputs
   pybind11,
+  torch,
+
+  # dependencies
+  addict,
+  mmengine,
+  numpy,
+  packaging,
+  pillow,
+  pyyaml,
+  yapf,
+
+  # tests
+  lmdb,
   onnx,
   onnxruntime,
-  scipy,
+  pytestCheckHook,
   pyturbojpeg,
+  scipy,
   tifffile,
-  lmdb,
-  mmengine,
+  torchvision,
 }:
 
 let
   inherit (torch) cudaCapabilities cudaPackages cudaSupport;
   inherit (cudaPackages) backendStdenv;
-
 in
 buildPythonPackage rec {
   pname = "mmcv";
   version = "2.2.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-mmlab";
     repo = "mmcv";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-NNF9sLJWV1q6uBE73LUW4UWwYm4TBMTBJjJkFArBmsc=";
   };
 
-  env.CUDA_HOME = lib.optionalString cudaSupport (lib.getDev cudaPackages.cuda_nvcc);
-
-  preConfigure =
-    ''
-      export MMCV_WITH_OPS=1
-    ''
-    + lib.optionalString cudaSupport ''
-      export CC=${backendStdenv.cc}/bin/cc
-      export CXX=${backendStdenv.cc}/bin/c++
-      export TORCH_CUDA_ARCH_LIST="${lib.concatStringsSep ";" cudaCapabilities}"
-      export FORCE_CUDA=1
-    '';
-
   postPatch = ''
-    substituteInPlace setup.py --replace-fail "cpu_use = 4" "cpu_use = $NIX_BUILD_CORES"
-  '';
-
-  preCheck = ''
-    # remove the conflicting source directory
-    rm -rf mmcv
+    substituteInPlace setup.py \
+      --replace-fail "cpu_use = 4" "cpu_use = $NIX_BUILD_CORES"
   '';
 
-  # test_cnn test_ops really requires gpus to be useful.
-  # some of the tests take exceedingly long time.
-  # the rest of the tests are disabled due to sandbox env.
-  disabledTests = [
-    "test_cnn"
-    "test_ops"
-    "test_fileclient"
-    "test_load_model_zoo"
-    "test_processing"
-    "test_checkpoint"
-    "test_hub"
-    "test_reader"
-  ];
-
   nativeBuildInputs = [
     ninja
     which
@@ -99,34 +73,69 @@ buildPythonPackage rec {
       ]
     );
 
+  dependencies = [
+    addict
+    mmengine
+    numpy
+    packaging
+    pillow
+    pyyaml
+    yapf
+
+    # opencv4
+    # torch
+  ];
+
+  env.CUDA_HOME = lib.optionalString cudaSupport (lib.getDev cudaPackages.cuda_nvcc);
+
+  preConfigure =
+    ''
+      export MMCV_WITH_OPS=1
+    ''
+    + lib.optionalString cudaSupport ''
+      export CC=${lib.getExe' backendStdenv.cc "cc"}
+      export CXX=${lib.getExe' backendStdenv.cc "c++"}
+      export TORCH_CUDA_ARCH_LIST="${lib.concatStringsSep ";" cudaCapabilities}"
+      export FORCE_CUDA=1
+    '';
+
+  pythonImportsCheck = [ "mmcv" ];
+
   nativeCheckInputs = [
-    pytestCheckHook
-    torchvision
     lmdb
     onnx
     onnxruntime
-    scipy
+    pytestCheckHook
     pyturbojpeg
+    scipy
     tifffile
+    torchvision
   ];
 
-  propagatedBuildInputs = [
-    mmengine
-    torch
-    opencv4
-    yapf
-    packaging
-    pillow
-    addict
-  ];
+  # remove the conflicting source directory
+  preCheck = ''
+    rm -rf mmcv
+  '';
 
-  pythonImportsCheck = [ "mmcv" ];
+  # test_cnn test_ops really requires gpus to be useful.
+  # some of the tests take exceedingly long time.
+  # the rest of the tests are disabled due to sandbox env.
+  disabledTests = [
+    "test_cnn"
+    "test_ops"
+    "test_fileclient"
+    "test_load_model_zoo"
+    "test_processing"
+    "test_checkpoint"
+    "test_hub"
+    "test_reader"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Foundational Library for Computer Vision Research";
     homepage = "https://github.com/open-mmlab/mmcv";
     changelog = "https://github.com/open-mmlab/mmcv/releases/tag/v${version}";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ rxiao ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ rxiao ];
   };
 }
