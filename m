From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sentence-transformers: 3.2.0 -> 3.2.1
Date: Mon, 21 Oct 2024 16:39:08 +0000
Message-ID: <350280.patch.9d3020640cbd@nixpkgs.nixlore.dev>
In-Reply-To: <350280@nixpkgs.nixlore.dev>
References: <350280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350280/commits/9d3020640cbd7f824455228955d59a99edf9485c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/UKPLab/sentence-transformers/compare/refs/tags/v3.2.0...v3.2.1

Changelog: https://github.com/UKPLab/sentence-transformers/releases/tag/3.2.1
---
 .../python-modules/sentence-transformers/default.nix     | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index c70ea216cd42..895b71d8cabe 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "sentence-transformers";
-  version = "3.2.0";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "UKPLab";
     repo = "sentence-transformers";
     rev = "refs/tags/v${version}";
-    hash = "sha256-T9y+usEOqz53Wv5gObD5o3gAlABHM3apoq/ySD5ynVg=";
+    hash = "sha256-5N5yObR3+3eV65ojFJFhzDbqtjNi/U2IhHlAaKttcVI=";
   };
 
   build-system = [ setuptools ];
@@ -65,11 +65,16 @@ buildPythonPackage rec {
   disabledTests = [
     # Tests require network access
     "test_cmnrl_same_grad"
+    "test_forward"
+    "test_initialization_with_embedding_dim"
+    "test_initialization_with_embedding_weights"
     "test_LabelAccuracyEvaluator"
     "test_model_card_reuse"
     "test_paraphrase_mining"
     "test_ParaphraseMiningEvaluator"
+    "test_save_and_load"
     "test_simple_encode"
+    "test_tokenize"
     "test_trainer"
     "test_trainer_invalid_column_names"
     "test_trainer_multi_dataset_errors"
