From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bayesian-optimization: 1.4.3 -> 1.5.1
Date: Tue, 30 Jul 2024 15:38:16 +0000
Message-ID: <331106.patch.07c5581f82cc@nixpkgs.nixlore.dev>
In-Reply-To: <331106@nixpkgs.nixlore.dev>
References: <331106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331106/commits/07c5581f82ccbc9755ed01199992d788e0224d7f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bayesian-optimization/BayesianOptimization/compare/refs/tags/v1.4.3...v1.5.1

Changelog: https://github.com/bayesian-optimization/BayesianOptimization/releases/tag/v1.5.1
---
 .../bayesian-optimization/default.nix         | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
index f8cfa8af8b4c..24b86e8f224b 100644
--- a/pkgs/development/python-modules/bayesian-optimization/default.nix
+++ b/pkgs/development/python-modules/bayesian-optimization/default.nix
@@ -3,34 +3,49 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  poetry-core,
   scikit-learn,
+  numpy,
   scipy,
   colorama,
+  jupyter,
+  matplotlib,
+  nbconvert,
+  nbformat,
   pytestCheckHook,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "bayesian-optimization";
-  version = "1.4.3";
-  format = "setuptools";
+  version = "1.5.1";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "bayesian-optimization";
     repo = "BayesianOptimization";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Bp/ZhVSW5lTGwnsd/doOXu++Gxw/51owCfMm96Qmgd4=";
+    hash = "sha256-pDgvdQhlJ5aMRGdi2qXRXVCdJRvrOP/Nr0SSZyHH1WM=";
   };
 
+  build-system = [ poetry-core ];
+
   propagatedBuildInputs = [
     scikit-learn
+    numpy
     scipy
     colorama
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    jupyter
+    matplotlib
+    nbconvert
+    nbformat
+    pytestCheckHook
+  ];
 
   pythonImportsCheck = [ "bayes_opt" ];
 
