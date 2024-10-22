From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bayesian-optimization: 1.5.1 -> 2.0.0
Date: Tue, 22 Oct 2024 16:49:08 +0000
Message-ID: <350515.patch.fc31ac4bed7b@nixpkgs.nixlore.dev>
In-Reply-To: <350515@nixpkgs.nixlore.dev>
References: <350515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350515/commits/fc31ac4bed7b96e9251c1c58eb949fecb26b5ad0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bayesian-optimization/BayesianOptimization/compare/refs/tags/v1.5.1...v2.0.0

Changelog: https://github.com/bayesian-optimization/BayesianOptimization/releases/tag/v2.0.0
---
 .../bayesian-optimization/default.nix         | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
index 582a6d507e6d..c5a7bcfd0a81 100644
--- a/pkgs/development/python-modules/bayesian-optimization/default.nix
+++ b/pkgs/development/python-modules/bayesian-optimization/default.nix
@@ -1,38 +1,41 @@
 {
-  stdenv,
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   poetry-core,
+
+  # dependencies
   scikit-learn,
   numpy,
   scipy,
   colorama,
+
+  # tests
   jupyter,
   matplotlib,
   nbconvert,
   nbformat,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "bayesian-optimization";
-  version = "1.5.1";
+  version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "bayesian-optimization";
     repo = "BayesianOptimization";
     rev = "refs/tags/v${version}";
-    hash = "sha256-pDgvdQhlJ5aMRGdi2qXRXVCdJRvrOP/Nr0SSZyHH1WM=";
+    hash = "sha256-XAO+UeHsOFAmUXqzMY/Iws1E738ZnU4Wz7E4YNIeGKY=";
   };
 
   build-system = [ poetry-core ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     scikit-learn
     numpy
     scipy
@@ -49,14 +52,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bayes_opt" ];
 
-  meta = with lib; {
-    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
-    description = ''
-      A Python implementation of global optimization with gaussian processes
-    '';
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Python implementation of global optimization with gaussian processes";
     homepage = "https://github.com/bayesian-optimization/BayesianOptimization";
     changelog = "https://github.com/bayesian-optimization/BayesianOptimization/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = [ maintainers.juliendehos ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.juliendehos ];
   };
 }
