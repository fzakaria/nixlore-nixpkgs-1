From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ctranslate2: migrate to pep517 builder
Date: Wed, 09 Apr 2025 00:16:00 +0000
Message-ID: <397246.patch.d7a6d3e33b31@nixpkgs.nixlore.dev>
In-Reply-To: <397246@nixpkgs.nixlore.dev>
References: <397246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397246/commits/d7a6d3e33b316f4fe88126e793a29f5b19e2ecaf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and update disabled tests.
---
 .../python-modules/ctranslate2/default.nix    | 21 +++----------------
 1 file changed, 3 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
index da76a4d63dbe..210d7aaacf02 100644
--- a/pkgs/development/python-modules/ctranslate2/default.nix
+++ b/pkgs/development/python-modules/ctranslate2/default.nix
@@ -20,19 +20,19 @@
 
 buildPythonPackage rec {
   inherit (ctranslate2-cpp) pname version src;
-  format = "setuptools";
+  pyproject = true;
 
   # https://github.com/OpenNMT/CTranslate2/tree/master/python
   sourceRoot = "${src.name}/python";
 
-  nativeBuildInputs = [
+  build-system = [
     pybind11
     setuptools
   ];
 
   buildInputs = [ ctranslate2-cpp ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     pyyaml
   ];
@@ -59,21 +59,6 @@ buildPythonPackage rec {
     export HOME=$TMPDIR
   '';
 
-  disabledTests = [
-    # AssertionError: assert 'int8' in {'float32'}
-    "test_get_supported_compute_types"
-    # Tensorflow (tf) not available in Python 3.12 yet
-    # To remove when https://github.com/NixOS/nixpkgs/pull/325224 is fixed
-    "test_opennmt_tf_model_conversion"
-    "test_opennmt_tf_model_quantization"
-    "test_opennmt_tf_model_conversion_invalid_vocab"
-    "test_opennmt_tf_model_conversion_invalid_dir"
-    "test_opennmt_tf_shared_embeddings_conversion"
-    "test_opennmt_tf_postnorm_transformer_conversion"
-    "test_opennmt_tf_gpt_conversion"
-    "test_opennmt_tf_multi_features"
-  ];
-
   disabledTestPaths = [
     # TODO: ModuleNotFoundError: No module named 'opennmt'
     "tests/test_opennmt_tf.py"
