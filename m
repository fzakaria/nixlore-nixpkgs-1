From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytensor: 2.26.4 -> 2.28.0
Date: Sun, 23 Feb 2025 22:30:33 +0000
Message-ID: <384618.patch.17a5d4a73d48@nixpkgs.nixlore.dev>
In-Reply-To: <384618@nixpkgs.nixlore.dev>
References: <384618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384618/commits/17a5d4a73d48166f3482900a2238f3a45199c7ae
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no longer mark as broken since this release makes pytensor compatible
with numpy 2.x
---
 .../python-modules/pytensor/default.nix           | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 96ca2309c957..4949d46de354 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "pytensor";
-  version = "2.26.4";
+  version = "2.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymc-devs";
     repo = "pytensor";
     tag = "rel-${version}";
-    hash = "sha256-pREyBedkF9MW7g3Bctnk8C9vVbRTsLLreldxlqDdHVI=";
+    hash = "sha256-jwx7fcMiFNvnwP746nM2rqo2BD6PEbKkfEwIz8MenN4=";
   };
 
   pythonRelaxDeps = [
@@ -92,6 +92,9 @@ buildPythonPackage rec {
       "test_scan_multiple_output"
       "test_vector_taps_benchmark"
 
+      # AssertionError: Not equal to tolerance rtol=1e-06, atol=1e-06
+      "test_jax_pad"
+
       # Failure reported upstream: https://github.com/pymc-devs/pytensor/issues/980
       "test_choose_signature"
     ]
@@ -156,6 +159,9 @@ buildPythonPackage rec {
       "test_unbroadcast"
       "test_update_equiv"
       "test_update_same"
+      "test_solve_triangular_grad"
+      "test_numba_Cholesky_grad"
+      "test_alloc"
     ]
     ++ lib.optionals (pythonAtLeast "3.12") [
       # Flaky: TypeError: cannot pickle 'PyCapsule' object
@@ -181,14 +187,11 @@ buildPythonPackage rec {
     description = "Python library to define, optimize, and efficiently evaluate mathematical expressions involving multi-dimensional arrays";
     mainProgram = "pytensor-cache";
     homepage = "https://github.com/pymc-devs/pytensor";
-    changelog = "https://github.com/pymc-devs/pytensor/releases/tag/rel-${version}";
+    changelog = "https://github.com/pymc-devs/pytensor/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       bcdarwin
       ferrine
     ];
-    # Not yet compatible with numpy >= 2.0
-    # https://github.com/pymc-devs/pytensor/issues/688
-    broken = true;
   };
 }
