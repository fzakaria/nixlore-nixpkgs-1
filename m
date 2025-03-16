From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.flowmc: 0.3.4 -> 0.4.0
Date: Sun, 16 Mar 2025 22:55:16 +0000
Message-ID: <390519.patch.a1615ba3610c@nixpkgs.nixlore.dev>
In-Reply-To: <390519@nixpkgs.nixlore.dev>
References: <390519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390519/commits/a1615ba3610cf7fb3ba7736c218b8ca263ef9d7a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/kazewong/flowMC/compare/flowMC-0.3.4...flowMC-0.4.0

Changelog: https://github.com/kazewong/flowMC/releases/tag/flowMC-0.4.0
---
 .../python-modules/flowmc/default.nix         | 39 ++++++++++++-------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/flowmc/default.nix b/pkgs/development/python-modules/flowmc/default.nix
index 93e38f051ae5..1d76461f239f 100644
--- a/pkgs/development/python-modules/flowmc/default.nix
+++ b/pkgs/development/python-modules/flowmc/default.nix
@@ -1,48 +1,59 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
-  setuptools,
+  hatchling,
 
   # dependencies
-  corner,
+  chex,
+  coveralls,
   equinox,
-  evosax,
   jax,
-  jaxlib,
+  jaxtyping,
   optax,
+  scikit-learn,
   tqdm,
 
-  # checks
+  # tests
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "flowmc";
-  version = "0.3.4";
+  version = "0.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "kazewong";
     repo = "flowMC";
     tag = "flowMC-${version}";
-    hash = "sha256-unvbNs0AOzW4OI+9y6KxoBC5yEjEz+q0PZblQLXCC/Y=";
+    hash = "sha256-ambi2BMFjWAggeJ3PdlRpdKVmZeePe5LbvuKzCgNV/k=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
+
+  pythonRelaxDeps = [
+    "jax"
+  ];
+
+  pythonRemoveDeps = [
+    # Not actual runtime dependencies
+    "pre-commit"
+    "pyright"
+    "pytest"
+    "ruff"
+  ];
 
   dependencies = [
-    corner
+    chex
+    coveralls
     equinox
-    evosax
     jax
-    jaxlib
+    jaxtyping
     optax
+    scikit-learn
     tqdm
   ];
 
