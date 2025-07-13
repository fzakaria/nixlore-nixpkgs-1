From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Revert "python3Packages.sentence-transformers: disable test that segfaults on Darwin"
Date: Sun, 13 Jul 2025 17:57:39 +0000
Message-ID: <424873.patch.1461cd184c35@nixpkgs.nixlore.dev>
In-Reply-To: <424873@nixpkgs.nixlore.dev>
References: <424873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424873/commits/1461cd184c35f84a0e8c165ccb9950d7f2bf5027
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2ae3d1aacf7520d853dd4ca8cbbc53a4394a5e0d.
---
 .../python-modules/sentence-transformers/default.nix         | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 1c4f1d5a2430..4a79c6daf465 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -123,10 +122,6 @@ buildPythonPackage rec {
     "tests/test_pretrained_stsb.py"
     "tests/test_sentence_transformer.py"
     "tests/test_train_stsb.py"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Segfault
-    "tests/test_sparse_tensor.py"
   ];
 
   # Sentence-transformer needs a writable hf_home cache
