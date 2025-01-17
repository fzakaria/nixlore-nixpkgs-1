From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.dask: 2024.12.1 -> 2025.1.0
Date: Fri, 17 Jan 2025 16:57:58 +0000
Message-ID: <374589.patch.a5a0036c2f43@nixpkgs.nixlore.dev>
In-Reply-To: <374589@nixpkgs.nixlore.dev>
References: <374589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374589/commits/a5a0036c2f4351304e2a351e22e23aa11e597549
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dask/dask/compare/refs/tags/2024.12.1...2025.1.0

Changelog: https://docs.dask.org/en/latest/changelog.html
---
 .../python-modules/dask/default.nix           | 44 +++++--------------
 1 file changed, 11 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
index 93b38b11b1f7..0a1d838a18d9 100644
--- a/pkgs/development/python-modules/dask/default.nix
+++ b/pkgs/development/python-modules/dask/default.nix
@@ -31,6 +31,7 @@
   dask-expr,
   hypothesis,
   pytest-asyncio,
+  pytest-mock,
   pytest-rerunfailures,
   pytest-xdist,
   pytestCheckHook,
@@ -39,14 +40,14 @@
 let
   self = buildPythonPackage rec {
     pname = "dask";
-    version = "2024.12.1";
+    version = "2025.1.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "dask";
       repo = "dask";
       tag = version;
-      hash = "sha256-QqvdldAHW2UYt1NXfk3Aa+oe97e+OpRbF8d6eKV3OJ4=";
+      hash = "sha256-KBqOyf471mNg3L9dYmR7IRSltEtC+VgC+6ptsoKgVmM=";
     };
 
     build-system = [ setuptools ];
@@ -88,12 +89,12 @@ let
     nativeCheckInputs =
       [
         dask-expr
-        pytestCheckHook
-        pytest-rerunfailures
-        pytest-xdist
-        # from panda[test]
         hypothesis
         pytest-asyncio
+        pytest-mock
+        pytest-rerunfailures
+        pytest-xdist
+        pytestCheckHook
       ]
       ++ self.optional-dependencies.array
       ++ self.optional-dependencies.dataframe
@@ -127,33 +128,10 @@ let
       "-m 'not network'"
     ];
 
-    disabledTests =
-      lib.optionals stdenv.hostPlatform.isDarwin [
-        # Test requires features of python3Packages.psutil that are
-        # blocked in sandboxed-builds
-        "test_auto_blocksize_csv"
-        # AttributeError: 'str' object has no attribute 'decode'
-        "test_read_dir_nometa"
-      ]
-      ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
-        # concurrent.futures.process.BrokenProcessPool: A process in the process pool terminated abpruptly...
-        "test_foldby_tree_reduction"
-        "test_to_bag"
-      ]
-      ++ [
-        # https://github.com/dask/dask/issues/10347#issuecomment-1589683941
-        "test_concat_categorical"
-        # AttributeError: 'ArrowStringArray' object has no attribute 'tobytes'. Did you mean: 'nbytes'?
-        "test_dot"
-        "test_dot_nan"
-        "test_merge_column_with_nulls"
-        # FileNotFoundError: [Errno 2] No such file or directory: '/build/tmp301jryv_/createme/0.part'
-        "test_to_csv_nodir"
-        "test_to_json_results"
-        # FutureWarning: Those tests should be working fine when pandas will have been upgraded to 2.1.1
-        "test_apply"
-        "test_apply_infer_columns"
-      ];
+    disabledTests = [
+      # UserWarning: Insufficient elements for `head`. 10 elements requested, only 5 elements available. Try passing larger `npartitions` to `head`.
+      "test_set_index_head_nlargest_string"
+    ];
 
     __darwinAllowLocalNetworking = true;
 
