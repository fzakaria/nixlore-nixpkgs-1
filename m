From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.anndata: fix build on aarch64-darwin
Date: Fri, 20 Jun 2025 22:25:59 +0000
Message-ID: <418562.patch.755e1298b9ad@nixpkgs.nixlore.dev>
In-Reply-To: <418562@nixpkgs.nixlore.dev>
References: <418562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418562/commits/755e1298b9add40a979d651313a0d6655148ae17
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/anndata/default.nix        | 99 ++++++++++---------
 1 file changed, 53 insertions(+), 46 deletions(-)

diff --git a/pkgs/development/python-modules/anndata/default.nix b/pkgs/development/python-modules/anndata/default.nix
index 8422becb6c41..4e79d8b013d8 100644
--- a/pkgs/development/python-modules/anndata/default.nix
+++ b/pkgs/development/python-modules/anndata/default.nix
@@ -25,6 +25,7 @@
   pythonOlder,
   scikit-learn,
   scipy,
+  stdenv,
   typing-extensions,
   zarr,
 }:
@@ -90,54 +91,60 @@ buildPythonPackage rec {
     "src/anndata/utils.py"
   ];
 
-  disabledTests = [
-    # doctests that require scanpy, creating a circular dependency chain. These
-    # do not work in disabledTestPaths for some reason.
-    "anndata._core.anndata.AnnData.concatenate"
-    "anndata._core.anndata.AnnData.obs_names_make_unique"
-    "anndata._core.anndata.AnnData.var_names_make_unique"
-    "anndata._core.merge.concat"
-    "anndata._core.merge.gen_reindexer"
-    "anndata._core.sparse_dataset.sparse_dataset"
-    "anndata._io.specs.registry.read_elem_as_dask"
-    "anndata._io.utils.report_read_key_on_error"
-    "anndata._io.utils.report_write_key_on_error"
-    "anndata._warnings.ImplicitModificationWarning"
-    "anndata.experimental.merge.concat_on_disk"
-    "anndata.experimental.multi_files._anncollection.AnnCollection"
-    "anndata.utils.make_index_unique"
-    "ci.scripts.min-deps.min_dep"
-    "concatenation.rst"
+  disabledTests =
+    [
+      # doctests that require scanpy, creating a circular dependency chain. These
+      # do not work in disabledTestPaths for some reason.
+      "anndata._core.anndata.AnnData.concatenate"
+      "anndata._core.anndata.AnnData.obs_names_make_unique"
+      "anndata._core.anndata.AnnData.var_names_make_unique"
+      "anndata._core.merge.concat"
+      "anndata._core.merge.gen_reindexer"
+      "anndata._core.sparse_dataset.sparse_dataset"
+      "anndata._io.specs.registry.read_elem_as_dask"
+      "anndata._io.utils.report_read_key_on_error"
+      "anndata._io.utils.report_write_key_on_error"
+      "anndata._warnings.ImplicitModificationWarning"
+      "anndata.experimental.merge.concat_on_disk"
+      "anndata.experimental.multi_files._anncollection.AnnCollection"
+      "anndata.utils.make_index_unique"
+      "ci.scripts.min-deps.min_dep"
+      "concatenation.rst"
 
-    # Tests that require cupy and GPU access. Introducing cupy as a dependency
-    # would make this package unfree and GPU access is not possible within the
-    # nix build environment anyhow.
-    "test_adata_raw_gpu"
-    "test_as_cupy_dask"
-    "test_as_dask_functions"
-    "test_concat_different_types_dask"
-    "test_concat_on_var_outer_join"
-    "test_concatenate_layers_misaligned"
-    "test_concatenate_layers_outer"
-    "test_concatenate_layers"
-    "test_concatenate_roundtrip"
-    "test_dask_to_memory_unbacked"
-    "test_ellipsis_index"
-    "test_error_on_mixed_device"
-    "test_gpu"
-    "test_io_spec_cupy"
-    "test_modify_view_component"
-    "test_nan_merge"
-    "test_pairwise_concat"
-    "test_raw_gpu"
-    "test_set_scalar_subset_X"
-    "test_transposed_concat"
-    "test_view_different_type_indices"
-    "test_view_of_view"
+      # Tests that require cupy and GPU access. Introducing cupy as a dependency
+      # would make this package unfree and GPU access is not possible within the
+      # nix build environment anyhow.
+      "test_adata_raw_gpu"
+      "test_as_cupy_dask"
+      "test_as_dask_functions"
+      "test_concat_different_types_dask"
+      "test_concat_on_var_outer_join"
+      "test_concatenate_layers_misaligned"
+      "test_concatenate_layers_outer"
+      "test_concatenate_layers"
+      "test_concatenate_roundtrip"
+      "test_dask_to_memory_unbacked"
+      "test_ellipsis_index"
+      "test_error_on_mixed_device"
+      "test_gpu"
+      "test_io_spec_cupy"
+      "test_modify_view_component"
+      "test_nan_merge"
+      "test_pairwise_concat"
+      "test_raw_gpu"
+      "test_set_scalar_subset_X"
+      "test_transposed_concat"
+      "test_view_different_type_indices"
+      "test_view_of_view"
 
-    # Tests that are seemingly broken. See https://github.com/scverse/anndata/issues/2017.
-    "test_concat_dask_sparse_matches_memory"
-  ];
+      # Tests that are seemingly broken. See https://github.com/scverse/anndata/issues/2017.
+      "test_concat_dask_sparse_matches_memory"
+    ]
+    ++ lib.optionals (stdenv.isAarch64 && stdenv.isDarwin) [
+      # RuntimeError: Cluster failed to start: [Errno 1] Operation not permitted
+      "test_dask_distributed_write"
+      "test_read_lazy_h5_cluster"
+    ];
 
   pythonImportsCheck = [ "anndata" ];
 
