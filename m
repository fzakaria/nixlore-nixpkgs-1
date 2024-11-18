From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jaxtyping: 0.2.34 -> 0.2.36
Date: Mon, 18 Nov 2024 06:43:27 +0000
Message-ID: <356885.patch.39e09b167374@nixpkgs.nixlore.dev>
In-Reply-To: <356885@nixpkgs.nixlore.dev>
References: <356885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356885/commits/39e09b167374dbc3c4e002c5a6630f7fec1390fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/patrick-kidger/jaxtyping/compare/v0.2.33...v0.2.36

Changelog:
https://github.com/patrick-kidger/jaxtyping/releases/tag/v0.2.36
---
 .../python-modules/jaxtyping/default.nix         | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/jaxtyping/default.nix b/pkgs/development/python-modules/jaxtyping/default.nix
index e741b66f27d3..22d5e9ba244c 100644
--- a/pkgs/development/python-modules/jaxtyping/default.nix
+++ b/pkgs/development/python-modules/jaxtyping/default.nix
@@ -1,15 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
   hatchling,
 
-  # dependencies
-  typeguard,
-
   # tests
   cloudpickle,
   equinox,
@@ -24,23 +20,19 @@
 let
   self = buildPythonPackage rec {
     pname = "jaxtyping";
-    version = "0.2.34";
+    version = "0.2.36";
     pyproject = true;
 
-    disabled = pythonOlder "3.9";
-
     src = fetchFromGitHub {
       owner = "google";
       repo = "jaxtyping";
       rev = "refs/tags/v${version}";
-      hash = "sha256-zkB8/+0PmBKDFhj9dd8QZ5Euglm+W3BBUM4dwFUYYW8=";
+      hash = "sha256-TXhHh6Nka9TOnfFPaNyHmLdTkhzyFEY0mLSfoDf9KQc=";
     };
 
     build-system = [ hatchling ];
 
-    dependencies = [ typeguard ];
-
-    pythonRelaxDeps = [ "typeguard" ];
+    pythonImportsCheck = [ "jaxtyping" ];
 
     nativeCheckInputs = [
       cloudpickle
@@ -64,8 +56,6 @@ let
       };
     };
 
-    pythonImportsCheck = [ "jaxtyping" ];
-
     meta = {
       description = "Type annotations and runtime checking for JAX arrays and PyTrees";
       homepage = "https://github.com/google/jaxtyping";
