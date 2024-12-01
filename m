From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.bambi: disable crashing tests on aarch64-darwin
Date: Sun, 01 Dec 2024 11:37:10 +0000
Message-ID: <360745.patch.3c0a0eb7e5d3@nixpkgs.nixlore.dev>
In-Reply-To: <360745@nixpkgs.nixlore.dev>
References: <360745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360745/commits/3c0a0eb7e5d3739513aeaf582ded5b5212137f4c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bambi/default.nix          | 83 +++++++++++--------
 1 file changed, 47 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index e85ae6b888fa..20f267b6d8da 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   arviz,
   blackjax,
   buildPythonPackage,
@@ -53,39 +54,49 @@ buildPythonPackage rec {
     export HOME=$(mktemp -d)
   '';
 
-  disabledTests = [
-    # Tests require network access
-    "test_alias_equal_to_name"
-    "test_average_by"
-    "test_ax"
-    "test_basic"
-    "test_censored_response"
-    "test_custom_prior"
-    "test_data_is_copied"
-    "test_distributional_model"
-    "test_elasticity"
-    "test_extra_namespace"
-    "test_fig_kwargs"
-    "test_gamma_with_splines"
-    "test_group_effects"
-    "test_hdi_prob"
-    "test_legend"
-    "test_model_with_group_specific_effects"
-    "test_model_with_intercept"
-    "test_model_without_intercept"
-    "test_non_distributional_model"
-    "test_normal_with_splines"
-    "test_predict_new_groups_fail"
-    "test_predict_new_groups"
-    "test_predict_offset"
-    "test_set_alias_warnings"
-    "test_subplot_kwargs"
-    "test_transforms"
-    "test_use_hdi"
-    "test_with_group_and_panel"
-    "test_with_groups"
-    "test_with_user_values"
-  ];
+  disabledTests =
+    [
+      # Tests require network access
+      "test_alias_equal_to_name"
+      "test_average_by"
+      "test_ax"
+      "test_basic"
+      "test_censored_response"
+      "test_custom_prior"
+      "test_data_is_copied"
+      "test_distributional_model"
+      "test_elasticity"
+      "test_extra_namespace"
+      "test_fig_kwargs"
+      "test_gamma_with_splines"
+      "test_group_effects"
+      "test_hdi_prob"
+      "test_legend"
+      "test_model_with_group_specific_effects"
+      "test_model_with_intercept"
+      "test_model_without_intercept"
+      "test_non_distributional_model"
+      "test_normal_with_splines"
+      "test_predict_new_groups_fail"
+      "test_predict_new_groups"
+      "test_predict_offset"
+      "test_set_alias_warnings"
+      "test_subplot_kwargs"
+      "test_transforms"
+      "test_use_hdi"
+      "test_with_group_and_panel"
+      "test_with_groups"
+      "test_with_user_values"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      # Python crash (in matplotlib)
+      # Fatal Python error: Aborted
+      "test_categorical_response"
+      "test_multiple_hsgp_and_by"
+      "test_multiple_outputs_with_alias"
+      "test_plot_priors"
+      "test_term_transformations"
+    ];
 
   disabledTestPaths = [
     # bayeux-ml is not available
@@ -97,11 +108,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bambi" ];
 
-  meta = with lib; {
+  meta = {
     description = "High-level Bayesian model-building interface";
     homepage = "https://bambinos.github.io/bambi";
     changelog = "https://github.com/bambinos/bambi/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
   };
 }
