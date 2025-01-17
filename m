From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.awkward: clean derivation
Date: Fri, 17 Jan 2025 12:39:33 +0000
Message-ID: <374526.patch.942e3746d853@nixpkgs.nixlore.dev>
In-Reply-To: <374526@nixpkgs.nixlore.dev>
References: <374526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374526/commits/942e3746d8530b7d889f5faed60a6ef17505bc54
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awkward/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/development/python-modules/awkward/default.nix b/pkgs/development/python-modules/awkward/default.nix
index 849b4b43b780..8722a72cf635 100644
--- a/pkgs/development/python-modules/awkward/default.nix
+++ b/pkgs/development/python-modules/awkward/default.nix
@@ -24,8 +24,6 @@
   pyarrow,
   pytest-xdist,
   pytestCheckHook,
-
-  stdenv,
 }:
 
 buildPythonPackage rec {
@@ -73,14 +71,6 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Need to be run on a GPU platform.
     "tests-cuda"
-    # JAX is broken
-    "tests/test_2603_custom_behaviors_with_jax.py"
-  ];
-
-  disabledTests = [
-    # AssertionError: Regex pattern did not match.
-    "test_serialise_with_nonserialisable_attrs"
-    "test_serialise_with_nonserialisable_attrs"
   ];
 
   meta = {
