From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.transformers: 4.42.4 -> 4.43.2
Date: Tue, 23 Jul 2024 20:54:40 +0000
Message-ID: <329508.patch.86f0eda71c32@nixpkgs.nixlore.dev>
In-Reply-To: <329508@nixpkgs.nixlore.dev>
References: <329508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329508/commits/86f0eda71c32da0048eab26b45d78a80064e42f3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/huggingface/transformers/compare/v4.42.4...v4.43.2

Changelog:
https://github.com/huggingface/transformers/releases/tag/v4.43.2
---
 .../python-modules/transformers/default.nix        | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index 54c5e7978682..976d3a0c2bc7 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -3,8 +3,11 @@
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
+
+  # build-system
   setuptools,
-  # propagated build inputs
+
+  # dependencies
   filelock,
   huggingface-hub,
   numpy,
@@ -16,7 +19,8 @@
   tokenizers,
   safetensors,
   tqdm,
-  # optional dependencies
+
+  # optional-dependencies
   diffusers,
   scikit-learn,
   tensorflow,
@@ -55,7 +59,7 @@
 
 buildPythonPackage rec {
   pname = "transformers";
-  version = "4.42.4";
+  version = "4.43.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -64,7 +68,7 @@ buildPythonPackage rec {
     owner = "huggingface";
     repo = "transformers";
     rev = "refs/tags/v${version}";
-    hash = "sha256-v5p63D8j1CNx3dCPa121auny5StEUpNK9IkPSugzAjg=";
+    hash = "sha256-TOuwdmuHUW/RoYl7XYLjjBuz7nAuvJWigka2Bf7yNuQ=";
   };
 
   build-system = [ setuptools ];
@@ -82,7 +86,7 @@ buildPythonPackage rec {
     tqdm
   ];
 
-  passthru.optional-dependencies =
+  optional-dependencies =
     let
       audio = [
         librosa
