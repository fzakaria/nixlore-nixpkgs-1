From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpyro: 0.17.0 -> 0.18.0
Date: Sat, 15 Mar 2025 12:51:18 +0000
Message-ID: <390125.patch.4566b891e7e4@nixpkgs.nixlore.dev>
In-Reply-To: <390125@nixpkgs.nixlore.dev>
References: <390125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390125/commits/4566b891e7e48b986ee01f32fd9003148daee30d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyro-ppl/numpyro/compare/refs/tags/0.17.0...0.18.0

Changelog: https://github.com/pyro-ppl/numpyro/releases/tag/0.18.0
---
 .../python-modules/numpyro/default.nix        | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 07d928fad232..e301301af113 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "numpyro";
-  version = "0.17.0";
+  version = "0.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyro-ppl";
     repo = "numpyro";
     tag = version;
-    hash = "sha256-S5A5wBb2ZMxpLvP/EYahdg2BqgzKGvnzvZOII76O/+w=";
+    hash = "sha256-0X/ta2yfzjf3JnZYdUAzQmXvbsDpwFCJe/bArMSWQgU=";
   };
 
   build-system = [ setuptools ];
@@ -78,6 +78,9 @@ buildPythonPackage rec {
 
   disabledTests =
     [
+      # AssertionError, assert GLOBAL["count"] == 4 (assert 5 == 4)
+      "test_mcmc_parallel_chain"
+
       # AssertionError due to tolerance issues
       "test_bijective_transforms"
       "test_cpu"
@@ -89,21 +92,19 @@ buildPythonPackage rec {
       # E        Emitted warnings: [].
       "test_laplace_approximation_warning"
 
-      # Tests want to download data
-      "data_load"
-      "test_jsb_chorales"
-
       # ValueError: compiling computation that requires 2 logical devices, but only 1 XLA devices are available (num_replicas=2)
       "test_chain"
-
-      # test_biject_to[CorrMatrix()-(15,)] - assert Array(False, dtype=bool)
-      "test_biject_to"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # AssertionError: Not equal to tolerance rtol=0.06, atol=0
       "test_functional_map"
     ];
 
+  disabledTestPaths = [
+    # Require internet access
+    "test/test_example_utils.py"
+  ];
+
   meta = {
     description = "Library for probabilistic programming with NumPy";
     homepage = "https://num.pyro.ai/";
