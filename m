From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sentence-transformers: 2.7.0 -> 3.1.0
Date: Sat, 14 Sep 2024 16:15:36 +0000
Message-ID: <341872.patch.7b00980e53bc@nixpkgs.nixlore.dev>
In-Reply-To: <341872@nixpkgs.nixlore.dev>
References: <341872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341872/commits/7b00980e53bc35cb3795b5dd758dbb7f517ccd28
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sentence-transformers: add missing test dependencies
---
 .../sentence-transformers/default.nix         | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 7b870da88879..1408405e8a66 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -13,14 +13,17 @@
   setuptools,
   tokenizers,
   torch,
-  torchvision,
   tqdm,
   transformers,
+  # test dependencies
+  accelerate,
+  datasets,
+  pytest-cov,
 }:
 
 buildPythonPackage rec {
   pname = "sentence-transformers";
-  version = "2.7.0";
+  version = "3.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -29,7 +32,7 @@ buildPythonPackage rec {
     owner = "UKPLab";
     repo = "sentence-transformers";
     rev = "refs/tags/v${version}";
-    hash = "sha256-xER+WHprW83KWJ0bom+lTn0HNU7PgGROnp/QLG1uUcw=";
+    hash = "sha256-Kp0B3+1zK45KypCaxH02U/JdzTBGwFAoxtmzek94QNI=";
   };
 
   build-system = [ setuptools ];
@@ -43,12 +46,16 @@ buildPythonPackage rec {
     sentencepiece
     tokenizers
     torch
-    torchvision
     tqdm
     transformers
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    accelerate
+    datasets
+    pytest-cov
+  ];
 
   pythonImportsCheck = [ "sentence_transformers" ];
 
@@ -71,6 +78,11 @@ buildPythonPackage rec {
     "tests/test_train_stsb.py"
   ];
 
+  # Sentence-transformer needs a writable hf_home cache
+  postInstall = ''
+    export HF_HOME=$(mktemp -d)
+  '';
+
   meta = with lib; {
     description = "Multilingual Sentence & Image Embeddings with BERT";
     homepage = "https://github.com/UKPLab/sentence-transformers";
