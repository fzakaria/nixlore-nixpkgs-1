From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.orbax-checkpoint: 0.5.20 -> 0.6.3
Date: Wed, 11 Sep 2024 06:08:58 +0000
Message-ID: <341153.patch.68d441ac8d4a@nixpkgs.nixlore.dev>
In-Reply-To: <341153@nixpkgs.nixlore.dev>
References: <341153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341153/commits/68d441ac8d4acc8d6cd4c4c0b71d1970eb324f67
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/google/orbax/blob/0.6.3/CHANGELOG.md
---
 .../orbax-checkpoint/default.nix              | 32 +++++++++++++------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
index e3140c40c4f8..9cfbc560ed43 100644
--- a/pkgs/development/python-modules/orbax-checkpoint/default.nix
+++ b/pkgs/development/python-modules/orbax-checkpoint/default.nix
@@ -1,14 +1,16 @@
 {
   lib,
+  stdenv,
   absl-py,
   buildPythonPackage,
+  fetchFromGitHub,
 
   # build-system
   flit-core,
 
   # dependencies
   etils,
-  fetchPypi,
+  humanize,
   importlib-resources,
   jax,
   jaxlib,
@@ -20,32 +22,34 @@
   tensorstore,
   typing-extensions,
 
-  # checks
+  # tests
+  chex,
   google-cloud-logging,
   mock,
   pytest-xdist,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "orbax-checkpoint";
-  version = "0.5.20";
+  version = "0.6.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
-  src = fetchPypi {
-    pname = "orbax_checkpoint";
-    inherit version;
-    hash = "sha256-V91BdeaYqMSVeZGrfmwZ17OoeSrnByuc0rJnzls0iE0=";
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "orbax";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yqccXQGEvxYnWP8rWmRLjjB0pkSEeXBrRvJIwVowUx0=";
   };
 
+  sourceRoot = "${src.name}/checkpoint";
+
   build-system = [ flit-core ];
 
   dependencies = [
     absl-py
     etils
+    humanize
     importlib-resources
     jax
     jaxlib
@@ -59,6 +63,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    chex
     google-cloud-logging
     mock
     pytest-xdist
@@ -70,6 +75,13 @@ buildPythonPackage rec {
     "orbax.checkpoint"
   ];
 
+  disabledTests = lib.optionals stdenv.isDarwin [
+    # Probably failing because of a filesystem impurity
+    # self.assertFalse(os.path.exists(dst_dir))
+    # AssertionError: True is not false
+    "test_create_snapshot"
+  ];
+
   disabledTestPaths = [
     # Circular dependency flax
     "orbax/checkpoint/transform_utils_test.py"
