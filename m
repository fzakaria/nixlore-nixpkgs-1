From: "Romeo Valentin" <romeov@stanford.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mlflow: add setuptools to propagatedBuildInputs
Date: Sun, 28 Jul 2024 23:59:37 +0000
Message-ID: <330747.patch.cfac36ceaafe@nixpkgs.nixlore.dev>
In-Reply-To: <330747@nixpkgs.nixlore.dev>
References: <330747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330747/commits/cfac36ceaafe4b35eb946cb9e3c6b7606417c437
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #330746.
Also fixes `python311Packages.mlflow` and `python310Packages.mlflow`.
`python313Packages.mlflow` is broken for unrelated reasons, see e.g. [here](https://github.com/NixOS/nixpkgs/pull/330747#issuecomment-2261283872).
---
 pkgs/development/python-modules/mlflow/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 923c39951657..db0a0f58ccea 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -54,9 +54,6 @@ buildPythonPackage rec {
   # Remove currently broken dependency `shap`, a model explainability package.
   # This seems quite unprincipled especially with tests not being enabled,
   # but not mlflow has a 'skinny' install option which does not require `shap`.
-  nativeBuildInputs = [
-    setuptools
-  ];
   pythonRemoveDeps = [ "shap" ];
   pythonRelaxDeps = [
     "packaging"
@@ -95,6 +92,7 @@ buildPythonPackage rec {
     requests
     scikit-learn
     scipy
+    setuptools
     #shap
     simplejson
     sqlalchemy
