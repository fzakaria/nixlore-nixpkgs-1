From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.dask-ml: skip failing tests
Date: Fri, 21 Mar 2025 23:13:29 +0000
Message-ID: <391973.patch.e5616864e344@nixpkgs.nixlore.dev>
In-Reply-To: <391973@nixpkgs.nixlore.dev>
References: <391973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391973/commits/e5616864e34445a6093669d5a17a8910acd71ea3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dask/dask-ml/issues/1016
---
 pkgs/development/python-modules/dask-ml/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask-ml/default.nix b/pkgs/development/python-modules/dask-ml/default.nix
index 9ec027fcb00a..0a3d34493f9f 100644
--- a/pkgs/development/python-modules/dask-ml/default.nix
+++ b/pkgs/development/python-modules/dask-ml/default.nix
@@ -69,8 +69,12 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # AttributeError: module 'numpy' has no attribute 'product'
-    "tests/test_svd.py"
+    # RuntimeError: Attempting to use an asynchronous Client in a synchronous context of `dask.compute`
+    # https://github.com/dask/dask-ml/issues/1016
+    "tests/model_selection/test_hyperband.py"
+    "tests/model_selection/test_incremental.py"
+    "tests/model_selection/test_incremental_warns.py"
+    "tests/model_selection/test_successive_halving.py"
   ];
 
   disabledTests = [
