From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sentence-transformers: disable test that segfaults on Darwin
Date: Sat, 05 Jul 2025 17:08:14 +0000
Message-ID: <422742.patch.2ae3d1aacf75@nixpkgs.nixlore.dev>
In-Reply-To: <422742@nixpkgs.nixlore.dev>
References: <422742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422742/commits/2ae3d1aacf7520d853dd4ca8cbbc53a4394a5e0d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sentence-transformers/default.nix         | 40 +++++++++++--------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 78da5b8823f4..bb205fa53f4b 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -101,23 +102,28 @@ buildPythonPackage rec {
     "test_trainer_multi_dataset_errors"
   ];
 
-  disabledTestPaths = [
-    # Tests require network access
-    "tests/cross_encoder/test_cross_encoder.py"
-    "tests/cross_encoder/test_train_stsb.py"
-    "tests/evaluation/test_information_retrieval_evaluator.py"
-    "tests/sparse_encoder/models/test_csr.py"
-    "tests/sparse_encoder/models/test_sparse_static_embedding.py"
-    "tests/sparse_encoder/test_opensearch_models.py"
-    "tests/sparse_encoder/test_pretrained.py"
-    "tests/sparse_encoder/test_sparse_encoder.py"
-    "tests/test_compute_embeddings.py"
-    "tests/test_model_card_data.py"
-    "tests/test_multi_process.py"
-    "tests/test_pretrained_stsb.py"
-    "tests/test_sentence_transformer.py"
-    "tests/test_train_stsb.py"
-  ];
+  disabledTestPaths =
+    [
+      # Tests require network access
+      "tests/cross_encoder/test_cross_encoder.py"
+      "tests/cross_encoder/test_train_stsb.py"
+      "tests/evaluation/test_information_retrieval_evaluator.py"
+      "tests/sparse_encoder/models/test_csr.py"
+      "tests/sparse_encoder/models/test_sparse_static_embedding.py"
+      "tests/sparse_encoder/test_opensearch_models.py"
+      "tests/sparse_encoder/test_pretrained.py"
+      "tests/sparse_encoder/test_sparse_encoder.py"
+      "tests/test_compute_embeddings.py"
+      "tests/test_model_card_data.py"
+      "tests/test_multi_process.py"
+      "tests/test_pretrained_stsb.py"
+      "tests/test_sentence_transformer.py"
+      "tests/test_train_stsb.py"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Segfault
+      "tests/test_sparse_tensor.py"
+    ];
 
   # Sentence-transformer needs a writable hf_home cache
   postInstall = ''
