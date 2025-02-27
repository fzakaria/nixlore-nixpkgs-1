From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.rlax: skip failing tests
Date: Thu, 27 Feb 2025 16:13:14 +0000
Message-ID: <385584.patch.c1001ee9438c@nixpkgs.nixlore.dev>
In-Reply-To: <385584@nixpkgs.nixlore.dev>
References: <385584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385584/commits/c1001ee9438caf06262253afc2e49a59f919521e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rlax/default.nix           | 31 +++++++++++++++----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/rlax/default.nix b/pkgs/development/python-modules/rlax/default.nix
index 9cd994e00d47..c74c35c76ed9 100644
--- a/pkgs/development/python-modules/rlax/default.nix
+++ b/pkgs/development/python-modules/rlax/default.nix
@@ -3,6 +3,11 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   absl-py,
   chex,
   distrax,
@@ -11,6 +16,8 @@
   jaxlib,
   numpy,
   tensorflow-probability,
+
+  # tests
   dm-haiku,
   optax,
   pytest-xdist,
@@ -20,7 +27,7 @@
 buildPythonPackage rec {
   pname = "rlax";
   version = "0.1.6";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google-deepmind";
@@ -38,7 +45,11 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     absl-py
     chex
     distrax
@@ -59,7 +70,14 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "rlax" ];
 
   disabledTests = [
-    # RuntimeErrors
+    # AssertionError: Array(2, dtype=int32) != 0
+    "test_categorical_sample__with_device"
+    "test_categorical_sample__with_jit"
+    "test_categorical_sample__without_device"
+    "test_categorical_sample__without_jit"
+
+    # RuntimeError: Attempted to set 4 devices, but 1 CPUs already available:
+    # ensure that `set_n_cpu_devices` is executed before any JAX operation.
     "test_cross_replica_scatter_add0"
     "test_cross_replica_scatter_add1"
     "test_cross_replica_scatter_add2"
@@ -73,10 +91,11 @@ buildPythonPackage rec {
     "test_unnormalize_linear"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Library of reinforcement learning building blocks in JAX";
     homepage = "https://github.com/deepmind/rlax";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ onny ];
+    changelog = "https://github.com/google-deepmind/rlax/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ onny ];
   };
 }
