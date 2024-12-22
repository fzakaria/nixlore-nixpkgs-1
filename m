From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.bambi: 0.14.0 -> 0.15.0
Date: Sun, 22 Dec 2024 00:06:31 +0000
Message-ID: <367242.patch.fa595fa76d6e@nixpkgs.nixlore.dev>
In-Reply-To: <367242@nixpkgs.nixlore.dev>
References: <367242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367242/commits/fa595fa76d6e890e8f6e7cd8785363b96971b447
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bambinos/bambi/compare/refs/tags/0.14.0...0.15.0

Changelog: https://github.com/bambinos/bambi/releases/tag/0.15.0
---
 .../python-modules/bambi/default.nix          | 42 ++++++++++++-------
 1 file changed, 26 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 20f267b6d8da..a71d435f862b 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -1,35 +1,42 @@
 {
   lib,
   stdenv,
-  arviz,
-  blackjax,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  arviz,
   formulae,
   graphviz,
-  numpyro,
   pandas,
   pymc,
+
+  # tests
+  blackjax,
+  numpyro,
   pytestCheckHook,
-  pythonOlder,
-  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "bambi";
-  version = "0.14.0";
+  version = "0.15.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "bambinos";
     repo = "bambi";
-    rev = "refs/tags/${version}";
-    hash = "sha256-kxrNNbZfC96/XHb1I7aUHYZdFJvGR80ZI8ell/0FQXc=";
+    tag = version;
+    hash = "sha256-G8RKTccsJRcLgTQPTOXAgK6ViVEwIQydUwdAexEJ2bc=";
   };
 
-  build-system = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   dependencies = [
     arviz
@@ -39,12 +46,15 @@ buildPythonPackage rec {
     pymc
   ];
 
-  # bayeux-ml is not available in nixpkgs
-  # optional-dependencies = {
-  #   jax = [ bayeux-ml ];
-  # };
+  optional-dependencies = {
+    jax = [
+      # not (yet) available in nixpkgs (https://github.com/NixOS/nixpkgs/pull/345438)
+      # bayeux-ml
+    ];
+  };
 
   nativeCheckInputs = [
+    # bayeux-ml
     blackjax
     numpyro
     pytestCheckHook
@@ -111,7 +121,7 @@ buildPythonPackage rec {
   meta = {
     description = "High-level Bayesian model-building interface";
     homepage = "https://bambinos.github.io/bambi";
-    changelog = "https://github.com/bambinos/bambi/releases/tag/${version}";
+    changelog = "https://github.com/bambinos/bambi/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
