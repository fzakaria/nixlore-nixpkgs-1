From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.sentence-transformers: 3.3.1 -> 3.4.1
Date: Thu, 23 Jan 2025 15:43:06 +0000
Message-ID: <376160.patch.4bcd6caca645@nixpkgs.nixlore.dev>
In-Reply-To: <376160@nixpkgs.nixlore.dev>
References: <376160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376160/commits/4bcd6caca645579a01f5e9ec1d613cca18afbf89
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/UKPLab/sentence-transformers/compare/refs/tags/v3.3.1...v3.4.1

Changelog:
https://github.com/UKPLab/sentence-transformers/releases/tag/v3.4.1
---
 .../sentence-transformers/default.nix               | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 49b0c4c42620..5ecd35e78a8c 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -28,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "sentence-transformers";
-  version = "3.3.1";
+  version = "3.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "UKPLab";
     repo = "sentence-transformers";
     tag = "v${version}";
-    hash = "sha256-D8LHzEVHRuayod084B05cL3OvZiO1ByDZLxROGxTD0I=";
+    hash = "sha256-TNqCukHdjQYxK/UkAV/lm+TTAm5NyoZjVPUyHPyE3Ko=";
   };
 
   build-system = [ setuptools ];
@@ -64,14 +63,18 @@ buildPythonPackage rec {
 
   disabledTests = [
     # Tests require network access
+    "test_LabelAccuracyEvaluator"
+    "test_ParaphraseMiningEvaluator"
+    "test_TripletEvaluator"
     "test_cmnrl_same_grad"
     "test_forward"
     "test_initialization_with_embedding_dim"
     "test_initialization_with_embedding_weights"
-    "test_LabelAccuracyEvaluator"
+    "test_loading_model2vec"
+    "test_model_card_base"
     "test_model_card_reuse"
+    "test_nanobeir_evaluator"
     "test_paraphrase_mining"
-    "test_ParaphraseMiningEvaluator"
     "test_save_and_load"
     "test_simple_encode"
     "test_tokenize"
