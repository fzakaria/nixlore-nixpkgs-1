From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.peft: 0.14.0 -> 0.15.0
Date: Tue, 25 Mar 2025 09:34:47 +0000
Message-ID: <393024.patch.72748ec9cf18@nixpkgs.nixlore.dev>
In-Reply-To: <393024@nixpkgs.nixlore.dev>
References: <393024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393024/commits/72748ec9cf18c6f7d3517c91457b768a9add8ed2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/peft/compare/refs/tags/v0.14.0...v0.15.0

Changelog: https://github.com/huggingface/peft/releases/tag/v0.15.0
---
 .../python-modules/peft/default.nix           | 86 +++++++++++++++----
 1 file changed, 71 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/peft/default.nix b/pkgs/development/python-modules/peft/default.nix
index 89d5219f6c9b..831970cdb825 100644
--- a/pkgs/development/python-modules/peft/default.nix
+++ b/pkgs/development/python-modules/peft/default.nix
@@ -2,52 +2,108 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  accelerate,
+  huggingface-hub,
   numpy,
   packaging,
   psutil,
   pyyaml,
+  safetensors,
   torch,
+  tqdm,
   transformers,
-  accelerate,
+
+  # tests
+  datasets,
+  diffusers,
+  parameterized,
+  pytest-cov-stub,
+  pytest-xdist,
+  pytestCheckHook,
+  scipy,
 }:
 
 buildPythonPackage rec {
   pname = "peft";
-  version = "0.14.0";
-  format = "pyproject";
-
-  disabled = pythonOlder "3.8";
+  version = "0.15.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
-    repo = pname;
+    repo = "peft";
     tag = "v${version}";
-    hash = "sha256-Bo8nqhxL6st/Nk9wSqly7FH+RNkT0baB+1bbTIolUis=";
+    hash = "sha256-vR0FoBDsSMQiSGgqMegPqPvDgq00fqF7d+jKvqgeCAg=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    accelerate
+    huggingface-hub
     numpy
     packaging
     psutil
     pyyaml
+    safetensors
     torch
+    tqdm
     transformers
-    accelerate
   ];
 
-  doCheck = false; # tries to download pretrained models
   pythonImportsCheck = [ "peft" ];
 
-  meta = with lib; {
+  nativeCheckInputs = [
+    datasets
+    diffusers
+    parameterized
+    pytest-cov-stub
+    pytest-xdist
+    pytestCheckHook
+    scipy
+  ];
+
+  pytestFlagsArray = [ "tests" ];
+
+  disabledTestPaths = [
+    # ValueError: Can't find 'adapter_config.json'
+    "tests/test_config.py"
+
+    # Require internet access to download a dataset
+    "tests/test_adaption_prompt.py"
+    "tests/test_auto.py"
+    "tests/test_boft.py"
+    "tests/test_cpt.py"
+    "tests/test_custom_models.py"
+    "tests/test_decoder_models.py"
+    "tests/test_encoder_decoder_models.py"
+    "tests/test_feature_extraction_models.py"
+    "tests/test_helpers.py"
+    "tests/test_hub_features.py"
+    "tests/test_incremental_pca.py"
+    "tests/test_initialization.py"
+    "tests/test_mixed.py"
+    "tests/test_multitask_prompt_tuning.py"
+    "tests/test_other.py"
+    "tests/test_other.py"
+    "tests/test_poly.py"
+    "tests/test_stablediffusion.py"
+    "tests/test_trainable_tokens.py"
+    "tests/test_tuners_utils.py"
+    "tests/test_vision_models.py"
+    "tests/test_xlora.py"
+  ];
+
+  meta = {
     homepage = "https://github.com/huggingface/peft";
     description = "State-of-the art parameter-efficient fine tuning";
     changelog = "https://github.com/huggingface/peft/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
     badPlatforms = [
       # No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package
       lib.systems.inspect.patterns.isDarwin
