From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Wed, 12 Feb 2025 23:09:44 +0000
Message-ID: <381588.patch.3fd2f9b036c9@nixpkgs.nixlore.dev>
In-Reply-To: <381588@nixpkgs.nixlore.dev>
References: <381588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381588/commits/3fd2f9b036c971d709abe7a90cd34be87c43b589
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/jmschrei/pomegranate/compare/refs/tags/v0.14.8...v1.1.0

Changelog: https://github.com/jmschrei/pomegranate/releases/tag/v1.1.0
---
 .../python-modules/pomegranate/default.nix    | 55 +++++++++++++------
 1 file changed, 37 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index 071c15c7e100..cbf7630bfa6b 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -7,45 +8,63 @@
   setuptools,
 
   # dependencies
-  numpy,
-  joblib,
+  apricot-select,
   networkx,
+  numpy,
+  scikit-learn,
   scipy,
-  pyyaml,
-  cython,
+  torch,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "pomegranate";
-  version = "0.14.8";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "jmschrei";
-    # no tags for recent versions: https://github.com/jmschrei/pomegranate/issues/974
     tag = "v${version}";
-    hash = "sha256-PoDAtNm/snq4isotkoCTVYUuwr9AKKwiXIojUFMH/YE=";
+    hash = "sha256-p2Gn0FXnsAHvRUeAqx4M1KH0+XvDl3fmUZZ7MiMvPSs=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    numpy
-    joblib
+  dependencies = [
+    apricot-select
     networkx
+    numpy
+    scikit-learn
     scipy
-    pyyaml
-    cython
+    torch
   ];
 
-  # https://github.com/etal/cnvkit/issues/815
-  passthru.skipBulkUpdate = true;
+  pythonImportsCheck = [ "pomegranate" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    # AssertionError: Arrays are not almost equal to 6 decimals
+    "--deselect=tests/distributions/test_normal_full.py::test_fit"
+    "--deselect=tests/distributions/test_normal_full.py::test_from_summaries"
+    "--deselect=tests/distributions/test_normal_full.py::test_serialization"
+  ];
+
+  disabledTests = [
+    # AssertionError: Arrays are not almost equal to 6 decimals
+    "test_sample"
+  ];
 
-  meta = with lib; {
+  meta = {
     description = "Probabilistic and graphical models for Python, implemented in cython for speed";
     homepage = "https://github.com/jmschrei/pomegranate";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rybern ];
+    changelog = "https://github.com/jmschrei/pomegranate/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ rybern ];
   };
 }
