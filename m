From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pytensor: 2.25.5 -> 2.26.3
Date: Mon, 11 Nov 2024 07:50:45 +0000
Message-ID: <355150.patch.37f501b81dfc@nixpkgs.nixlore.dev>
In-Reply-To: <355150@nixpkgs.nixlore.dev>
References: <355150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355150/commits/37f501b81dfc861f18ac2ef71bc6b6a33ccd83ba
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pymc-devs/pytensor/compare/refs/tags/rel-2.25.5...rel-2.26.3

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-2.26.3
---
 .../python-modules/pytensor/default.nix       | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 21dd73ae2524..99b4d3815424 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -20,8 +20,8 @@
   jax,
   jaxlib,
   numba,
-  pytest-mock,
   pytestCheckHook,
+  pytest-mock,
   tensorflow-probability,
 
   nix-update-script,
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "pytensor";
-  version = "2.25.5";
+  version = "2.26.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pytensor";
     rev = "refs/tags/rel-${version}";
-    hash = "sha256-tEIDuMAY+rMBqzHLnhbSqOoWzjIbZKCWWMx/uej2pOU=";
+    hash = "sha256-+YdUZj5Edbm+jm6s/0RflQVVQg3enBwlmBwpLrk3534=";
   };
 
   pythonRelaxDeps = [
@@ -62,8 +62,8 @@ buildPythonPackage rec {
     jax
     jaxlib
     numba
-    pytest-mock
     pytestCheckHook
+    pytest-mock
     tensorflow-probability
   ];
 
@@ -73,13 +73,22 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pytensor" ];
 
+  # Ensure that the installed package is used instead of the source files from the current workdir
+  preCheck = ''
+    rm -rf pytensor
+  '';
+
   disabledTests = [
     # benchmarks (require pytest-benchmark):
     "test_elemwise_speed"
     "test_fused_elemwise_benchmark"
     "test_logsumexp_benchmark"
+    "test_minimal_random_function_call_benchmark"
     "test_scan_multiple_output"
     "test_vector_taps_benchmark"
+
+    # Failure reported upstream: https://github.com/pymc-devs/pytensor/issues/980
+    "test_choose_signature"
   ];
 
   disabledTestPaths = [
@@ -100,7 +109,7 @@ buildPythonPackage rec {
     description = "Python library to define, optimize, and efficiently evaluate mathematical expressions involving multi-dimensional arrays";
     mainProgram = "pytensor-cache";
     homepage = "https://github.com/pymc-devs/pytensor";
-    changelog = "https://github.com/pymc-devs/pytensor/releases";
+    changelog = "https://github.com/pymc-devs/pytensor/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       bcdarwin
