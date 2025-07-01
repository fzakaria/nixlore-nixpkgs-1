From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sentence-transformers: 4.1.0 -> 5.0.0
Date: Tue, 01 Jul 2025 22:05:35 +0000
Message-ID: <421623.patch.8fc4a3c33839@nixpkgs.nixlore.dev>
In-Reply-To: <421623@nixpkgs.nixlore.dev>
References: <421623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421623/commits/8fc4a3c338393fa279bcab449fd372ba2cd4f072
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/UKPLab/sentence-transformers/compare/refs/tags/v4.1.0...refs/tags/v5.0.0

Changelog: https://github.com/UKPLab/sentence-transformers/releases/tag/v5.0.0
---
 .../sentence-transformers/default.nix         | 21 +++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index eee47d3f3969..78da5b8823f4 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "sentence-transformers";
-  version = "4.1.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "UKPLab";
     repo = "sentence-transformers";
     tag = "v${version}";
-    hash = "sha256-9Mg3+7Yxf195h4cUNLP/Z1PrauxanHJfS8OV2JIwRj4=";
+    hash = "sha256-7HdeNyB3hMJEwHenN2hUEGG2MdQ++nF3nyAYJv7jhyA=";
   };
 
   build-system = [ setuptools ];
@@ -76,14 +76,26 @@ buildPythonPackage rec {
     "test_initialization_with_embedding_dim"
     "test_initialization_with_embedding_weights"
     "test_loading_model2vec"
+    "test_mine_hard_negatives_with_prompt"
     "test_model_card_base"
     "test_model_card_reuse"
     "test_nanobeir_evaluator"
     "test_paraphrase_mining"
     "test_pretrained_model"
+    "test_router_as_middle_module"
+    "test_router_backwards_compatibility"
+    "test_router_encode"
+    "test_router_load_with_config"
+    "test_router_save_load"
+    "test_router_save_load_with_custom_default_route"
+    "test_router_save_load_with_multiple_modules_per_route"
+    "test_router_save_load_without_default_route"
+    "test_router_with_trainer"
+    "test_router_with_trainer_without_router_mapping"
     "test_save_and_load"
     "test_simple_encode"
     "test_tokenize"
+    "test_train_stsb"
     "test_trainer"
     "test_trainer_invalid_column_names"
     "test_trainer_multi_dataset_errors"
@@ -94,6 +106,11 @@ buildPythonPackage rec {
     "tests/cross_encoder/test_cross_encoder.py"
     "tests/cross_encoder/test_train_stsb.py"
     "tests/evaluation/test_information_retrieval_evaluator.py"
+    "tests/sparse_encoder/models/test_csr.py"
+    "tests/sparse_encoder/models/test_sparse_static_embedding.py"
+    "tests/sparse_encoder/test_opensearch_models.py"
+    "tests/sparse_encoder/test_pretrained.py"
+    "tests/sparse_encoder/test_sparse_encoder.py"
     "tests/test_compute_embeddings.py"
     "tests/test_model_card_data.py"
     "tests/test_multi_process.py"
