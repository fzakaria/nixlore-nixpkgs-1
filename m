From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sentence-transformers: 2.7.0 -> 3.1.0
Date: Wed, 18 Sep 2024 08:17:10 +0000
Message-ID: <342752.patch.b826af20c0cf@nixpkgs.nixlore.dev>
In-Reply-To: <342752@nixpkgs.nixlore.dev>
References: <342752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342752/commits/b826af20c0cff8377fb7d91c3bcc76ad135a02a6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/UKPLab/sentence-transformers/compare/v3.0.1...v3.1.0

Changelog:
https://github.com/UKPLab/sentence-transformers/releases/tag/v3.1.0
---
 .../sentence-transformers/default.nix         | 59 +++++++++++++------
 1 file changed, 41 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 7b870da88879..2b0177ffc3c4 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -1,35 +1,41 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   huggingface-hub,
   nltk,
   numpy,
-  pytestCheckHook,
-  pythonOlder,
   scikit-learn,
   scipy,
   sentencepiece,
-  setuptools,
   tokenizers,
   torch,
-  torchvision,
   tqdm,
   transformers,
+
+  # tests
+  accelerate,
+  datasets,
+  pytestCheckHook,
+  pytest-cov,
 }:
 
 buildPythonPackage rec {
   pname = "sentence-transformers";
-  version = "2.7.0";
+  version = "3.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "UKPLab";
     repo = "sentence-transformers";
     rev = "refs/tags/v${version}";
-    hash = "sha256-xER+WHprW83KWJ0bom+lTn0HNU7PgGROnp/QLG1uUcw=";
+    hash = "sha256-Kp0B3+1zK45KypCaxH02U/JdzTBGwFAoxtmzek94QNI=";
   };
 
   build-system = [ setuptools ];
@@ -43,39 +49,56 @@ buildPythonPackage rec {
     sentencepiece
     tokenizers
     torch
-    torchvision
     tqdm
     transformers
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    accelerate
+    datasets
+    pytestCheckHook
+    pytest-cov
+  ];
 
   pythonImportsCheck = [ "sentence_transformers" ];
 
   disabledTests = [
     # Tests require network access
-    "test_simple_encode"
-    "test_paraphrase_mining"
     "test_cmnrl_same_grad"
     "test_LabelAccuracyEvaluator"
+    "test_model_card_reuse"
+    "test_paraphrase_mining"
     "test_ParaphraseMiningEvaluator"
+    "test_simple_encode"
+    "test_trainer"
+    "test_trainer_invalid_column_names"
+    "test_trainer_multi_dataset_errors"
   ];
 
   disabledTestPaths = [
     # Tests require network access
-    "tests/test_pretrained_stsb.py"
-    "tests/test_sentence_transformer.py"
+    "tests/evaluation/test_information_retrieval_evaluator.py"
     "tests/test_compute_embeddings.py"
-    "tests/test_multi_process.py"
     "tests/test_cross_encoder.py"
+    "tests/test_model_card_data.py"
+    "tests/test_multi_process.py"
+    "tests/test_pretrained_stsb.py"
+    "tests/test_sentence_transformer.py"
     "tests/test_train_stsb.py"
   ];
 
-  meta = with lib; {
+  # Sentence-transformer needs a writable hf_home cache
+  postInstall = ''
+    export HF_HOME=$(mktemp -d)
+  '';
+
+  meta = {
     description = "Multilingual Sentence & Image Embeddings with BERT";
     homepage = "https://github.com/UKPLab/sentence-transformers";
     changelog = "https://github.com/UKPLab/sentence-transformers/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ dit7ya ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dit7ya ];
+    # Segmentation fault at import
+    broken = stdenv.hostPlatform.system == "x86_64-darwin";
   };
 }
