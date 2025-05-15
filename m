From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tinygrad: 0.10.2 -> 0.10.3
Date: Thu, 15 May 2025 11:35:13 +0000
Message-ID: <407329.patch.6abf5db60336@nixpkgs.nixlore.dev>
In-Reply-To: <407329@nixpkgs.nixlore.dev>
References: <407329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407329/commits/6abf5db6033690c5ca61fc6274617fe079e0447b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tinygrad/tinygrad/compare/refs/tags/v0.10.2...refs/tags/v0.10.3

Changelog: https://github.com/tinygrad/tinygrad/releases/tag/v0.10.3
---
 pkgs/development/python-modules/tinygrad/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
index 5619e20d518d..cf4e0c43162a 100644
--- a/pkgs/development/python-modules/tinygrad/default.nix
+++ b/pkgs/development/python-modules/tinygrad/default.nix
@@ -32,6 +32,7 @@
   hypothesis,
   jax,
   librosa,
+  ml-dtypes,
   networkx,
   numpy,
   onnx,
@@ -44,6 +45,7 @@
   torch,
   tqdm,
   transformers,
+  z3-solver,
 
   # passthru
   tinygrad,
@@ -54,14 +56,14 @@
 
 buildPythonPackage rec {
   pname = "tinygrad";
-  version = "0.10.2";
+  version = "0.10.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tinygrad";
     repo = "tinygrad";
     tag = "v${version}";
-    hash = "sha256-BXQMacp6QjlgsVwhp2pxEZkRylZfKQhqIh92/0dPlfg=";
+    hash = "sha256-IQ0EAjj8kYUwzvMsAiNnvRm/twC40r9JWXUocaETjC8=";
   };
 
   patches = [
@@ -150,6 +152,7 @@ buildPythonPackage rec {
     hypothesis
     jax
     librosa
+    ml-dtypes
     networkx
     numpy
     onnx
@@ -162,6 +165,7 @@ buildPythonPackage rec {
     torch
     tqdm
     transformers
+    z3-solver
   ] ++ networkx.optional-dependencies.extra;
 
   disabledTests =
