From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.hyppo: 0.5.1 -> 0.5.2
Date: Wed, 18 Jun 2025 12:08:50 +0000
Message-ID: <417820.patch.14cbd31ba909@nixpkgs.nixlore.dev>
In-Reply-To: <417820@nixpkgs.nixlore.dev>
References: <417820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417820/commits/14cbd31ba909c060ad9a028b9ca11b177c6cb929
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/neurodata/hyppo/compare/refs/tags/v0.5.1...refs/tags/v0.5.2

Changelog: https://github.com/neurodata/hyppo/releases/tag/v0.5.2
---
 .../python-modules/hyppo/default.nix          | 35 ++++++++++++-------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/hyppo/default.nix b/pkgs/development/python-modules/hyppo/default.nix
index dee9a7124c34..fef99ca10b24 100644
--- a/pkgs/development/python-modules/hyppo/default.nix
+++ b/pkgs/development/python-modules/hyppo/default.nix
@@ -1,32 +1,39 @@
 {
   lib,
-  autograd,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  autograd,
   future,
-  matplotlib,
   numba,
   numpy,
-  pytestCheckHook,
-  pythonOlder,
+  pandas,
+  patsy,
   scikit-learn,
   scipy,
+  statsmodels,
+
+  # tests
+  matplotlib,
+  pytest-xdist,
+  pytestCheckHook,
   seaborn,
-  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "hyppo";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "neurodata";
     repo = "hyppo";
     tag = "v${version}";
-    hash = "sha256-bYxqYSOOifQE3gbw8vNk/A13D5TPx7ERSgFvRHMXKGM=";
+    hash = "sha256-7Y+UhneIGwqjsPCnGAQWF/l4r1gFbYs3fdHhV46ZBjA=";
   };
 
   # some of the doctests (4/21) are broken, e.g. unbound variables, nondeterministic with insufficient tolerance, etc.
@@ -42,11 +49,15 @@ buildPythonPackage rec {
     future
     numba
     numpy
+    pandas
+    patsy
     scikit-learn
     scipy
+    statsmodels
   ];
 
   nativeCheckInputs = [
+    pytest-xdist
     pytestCheckHook
     matplotlib
     seaborn
@@ -55,11 +66,11 @@ buildPythonPackage rec {
     "hyppo"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/neurodata/hyppo";
     description = "Python package for multivariate hypothesis testing";
     changelog = "https://github.com/neurodata/hyppo/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
   };
 }
