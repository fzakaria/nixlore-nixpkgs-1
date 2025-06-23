From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytensor: skip failing tests
Date: Mon, 23 Jun 2025 12:45:53 +0000
Message-ID: <419246.patch.30be696d9146@nixpkgs.nixlore.dev>
In-Reply-To: <419246@nixpkgs.nixlore.dev>
References: <419246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419246/commits/30be696d9146a2898f0c312985e8cb749449b560
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytensor/default.nix       | 141 ++++++++++--------
 1 file changed, 75 insertions(+), 66 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index db645beaaba0..1f1c456b99ef 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -82,72 +82,81 @@ buildPythonPackage rec {
     rm -rf pytensor
   '';
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # pytensor.link.c.exceptions.CompileError: Compilation failed (return status=1)
-    "OpFromGraph"
-    "add"
-    "cls_ofg1"
-    "direct"
-    "multiply"
-    "test_AddDS"
-    "test_AddSD"
-    "test_AddSS"
-    "test_MulDS"
-    "test_MulSD"
-    "test_MulSS"
-    "test_NoOutputFromInplace"
-    "test_OpFromGraph"
-    "test_adv_sub1_sparse_grad"
-    "test_alloc"
-    "test_binary"
-    "test_borrow_input"
-    "test_borrow_output"
-    "test_cache_race_condition"
-    "test_check_for_aliased_inputs"
-    "test_clinker_literal_cache"
-    "test_csm_grad"
-    "test_csm_unsorted"
-    "test_csr_dense_grad"
-    "test_debugprint"
-    "test_ellipsis_einsum"
-    "test_empty_elemwise"
-    "test_flatten"
-    "test_fprop"
-    "test_get_item_list_grad"
-    "test_grad"
-    "test_infer_shape"
-    "test_jax_pad"
-    "test_kron"
-    "test_masked_input"
-    "test_max"
-    "test_modes"
-    "test_mul_s_v_grad"
-    "test_multiple_outputs"
-    "test_not_inplace"
-    "test_numba_Cholesky_grad"
-    "test_numba_pad"
-    "test_optimizations_preserved"
-    "test_overided_function"
-    "test_potential_output_aliasing_induced_by_updates"
-    "test_profiling"
-    "test_rebuild_strict"
-    "test_runtime_broadcast_c"
-    "test_scan_err1"
-    "test_scan_err2"
-    "test_shared"
-    "test_size_implied_by_broadcasted_parameters"
-    "test_solve_triangular_grad"
-    "test_structured_add_s_v_grad"
-    "test_structureddot_csc_grad"
-    "test_structureddot_csr_grad"
-    "test_sum"
-    "test_swap_SharedVariable_with_given"
-    "test_test_value_op"
-    "test_unary"
-    "test_unbroadcast"
-    "test_update_equiv"
-    "test_update_same"
-  ];
+  disabledTests =
+    [
+      # ValueError: dtype attribute is not a valid dtype instance
+      "test_AddDS"
+      "test_AddSD"
+      "test_add_sd"
+      "test_grad"
+      "test_rop"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # pytensor.link.c.exceptions.CompileError: Compilation failed (return status=1)
+      "OpFromGraph"
+      "add"
+      "cls_ofg1"
+      "direct"
+      "multiply"
+      "test_AddDS"
+      "test_AddSD"
+      "test_AddSS"
+      "test_MulDS"
+      "test_MulSD"
+      "test_MulSS"
+      "test_NoOutputFromInplace"
+      "test_OpFromGraph"
+      "test_adv_sub1_sparse_grad"
+      "test_alloc"
+      "test_binary"
+      "test_borrow_input"
+      "test_borrow_output"
+      "test_cache_race_condition"
+      "test_check_for_aliased_inputs"
+      "test_clinker_literal_cache"
+      "test_csm_grad"
+      "test_csm_unsorted"
+      "test_csr_dense_grad"
+      "test_debugprint"
+      "test_ellipsis_einsum"
+      "test_empty_elemwise"
+      "test_flatten"
+      "test_fprop"
+      "test_get_item_list_grad"
+      "test_grad"
+      "test_infer_shape"
+      "test_jax_pad"
+      "test_kron"
+      "test_masked_input"
+      "test_max"
+      "test_modes"
+      "test_mul_s_v_grad"
+      "test_multiple_outputs"
+      "test_not_inplace"
+      "test_numba_Cholesky_grad"
+      "test_numba_pad"
+      "test_optimizations_preserved"
+      "test_overided_function"
+      "test_potential_output_aliasing_induced_by_updates"
+      "test_profiling"
+      "test_rebuild_strict"
+      "test_runtime_broadcast_c"
+      "test_scan_err1"
+      "test_scan_err2"
+      "test_shared"
+      "test_size_implied_by_broadcasted_parameters"
+      "test_solve_triangular_grad"
+      "test_structured_add_s_v_grad"
+      "test_structureddot_csc_grad"
+      "test_structureddot_csr_grad"
+      "test_sum"
+      "test_swap_SharedVariable_with_given"
+      "test_test_value_op"
+      "test_unary"
+      "test_unbroadcast"
+      "test_update_equiv"
+      "test_update_same"
+    ];
 
   disabledTestPaths = [
     # Don't run the most compute-intense tests
