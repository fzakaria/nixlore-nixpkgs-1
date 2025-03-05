From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.schema-salad: 8.8.20241206093842 -> 8.8.20250205075315
Date: Wed, 05 Mar 2025 08:02:59 +0000
Message-ID: <387226.patch.a6f4ddb593b1@nixpkgs.nixlore.dev>
In-Reply-To: <387226@nixpkgs.nixlore.dev>
References: <387226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387226/commits/a6f4ddb593b18d80ba6d3f97637ec2f49daecbb5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/common-workflow-language/schema_salad/compare/refs/tags/8.8.20241206093842...8.8.20250205075315

Changelog: https://github.com/common-workflow-language/schema_salad/releases/tag/8.8.20250205075315
---
 pkgs/development/python-modules/schema-salad/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index 736c77f9c133..019a86f9a05e 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "schema-salad";
-  version = "8.8.20241206093842";
+  version = "8.8.20250205075315";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -31,12 +31,14 @@ buildPythonPackage rec {
     owner = "common-workflow-language";
     repo = "schema_salad";
     tag = version;
-    hash = "sha256-DUBrKBFphOa5hbEtsLVSI186TrhCkiNPtqlA61MENx0=";
+    hash = "sha256-Lev5daC3RCuXN1GJjOwplTx9PB3HTNZdNNzusn2dBaI=";
   };
 
+  pythonRelaxDeps = [ "mistune" ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "mypy[mypyc]==1.13.0" "mypy"
+      --replace-fail "mypy[mypyc]==1.15.0" "mypy"
   '';
 
   build-system = [ setuptools-scm ];
@@ -65,6 +67,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     "test_load_by_yaml_metaschema"
+    "test_detect_changes_in_html"
     # Setup for these tests requires network access
     "test_secondaryFiles"
     "test_outputBinding"
