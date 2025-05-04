From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.lm-eval: list new unpackaged optional-dependencies
Date: Sun, 04 May 2025 22:15:41 +0000
Message-ID: <404229.patch.7b28b63ad81d@nixpkgs.nixlore.dev>
In-Reply-To: <404229@nixpkgs.nixlore.dev>
References: <404229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404229/commits/7b28b63ad81dfd253c2027d0578a622bdb2efbac
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a follow-up to bump to 0.4.8. No functional changes, just
documenting what is not included with nixpkgs.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/lm-eval/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lm-eval/default.nix b/pkgs/development/python-modules/lm-eval/default.nix
index 4fbd9dc93ef7..90c7350d3edc 100644
--- a/pkgs/development/python-modules/lm-eval/default.nix
+++ b/pkgs/development/python-modules/lm-eval/default.nix
@@ -104,6 +104,7 @@ buildPythonPackage rec {
     math = [
       sympy
       antlr4-python3-runtime
+      # math_verify[antlr4_11_0]
     ];
     optimum = [ optimum ] ++ optimum.optional-dependencies.openvino;
     sentencepiece = [ sentencepiece ];
@@ -115,7 +116,7 @@ buildPythonPackage rec {
     ];
     # Still missing dependencies for the following:
     # deepsparse, gptq, ibm_watsonx_ai, multilingual, promptsource, sparseml,
-    # zeno, gptqmodel, japanese_leaderboard; all = [...];
+    # zeno, gptqmodel, japanese_leaderboard, sae_lens, sparsify; all = [...];
   };
 
   pythonImportsCheck = [ "lm_eval" ];
