From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpyro: 0.16.1 -> 0.17.0
Date: Fri, 07 Feb 2025 00:07:02 +0000
Message-ID: <379958.patch.fcbfaf3528ea@nixpkgs.nixlore.dev>
In-Reply-To: <379958@nixpkgs.nixlore.dev>
References: <379958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379958/commits/fcbfaf3528eae27b9eefb52ce457fdab5cf7e1c2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyro-ppl/numpyro/compare/refs/tags/0.16.1...0.17.0

Changelog: https://github.com/pyro-ppl/numpyro/releases/tag/0.17.0
---
 .../python-modules/numpyro/default.nix        | 53 +++----------------
 1 file changed, 7 insertions(+), 46 deletions(-)

diff --git a/pkgs/development/python-modules/numpyro/default.nix b/pkgs/development/python-modules/numpyro/default.nix
index 8decec762030..1f6a867a81e4 100644
--- a/pkgs/development/python-modules/numpyro/default.nix
+++ b/pkgs/development/python-modules/numpyro/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "numpyro";
-  version = "0.16.1";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyro-ppl";
     repo = "numpyro";
     tag = version;
-    hash = "sha256-6i7LPdmMakGeLujhA9d7Ep9oiVcND3ni/jzUkqgEqxw=";
+    hash = "sha256-S5A5wBb2ZMxpLvP/EYahdg2BqgzKGvnzvZOII76O/+w=";
   };
 
   build-system = [ setuptools ];
@@ -76,64 +76,25 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # jax.errors.UnexpectedTracerError: Encountered an unexpected tracer
-    "test_haiku_state_dropout_smoke"
-    "test_flax_state_dropout_smoke"
-
     # AssertionError due to tolerance issues
-    "test_beta_binomial_log_prob"
-    "test_collapse_beta"
-    "test_cpu"
-    "test_gamma_poisson"
-    "test_gof"
-    "test_hpdi"
-    "test_kl_dirichlet_dirichlet"
-    "test_kl_univariate"
-    "test_mean_var"
-    # since jax update to 0.5.0
-    "test_analytic_kl_2"
-    "test_analytic_kl_3"
-    "test_apply_kernel"
-    "test_beta_bernoulli"
-    "test_biject_to"
     "test_bijective_transforms"
-    "test_change_point_x64"
-    "test_cholesky_update"
-    "test_dais_vae"
-    "test_discrete_gibbs_multiple_sites_chain"
+    "test_cpu"
     "test_entropy_categorical"
     "test_gaussian_model"
-    "test_get_proposal_loc_and_scale"
-    "test_guide_plate_contraction"
-    "test_kernel_forward"
+
+    # >       with pytest.warns(UserWarning, match="Hessian of log posterior"):
+    # E       Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.
+    # E        Emitted warnings: [].
     "test_laplace_approximation_warning"
-    "test_log_prob_gradient"
-    "test_logistic_regression"
-    "test_logistic_regression_x64"
-    "test_scale"
-    "test_scan_svi"
-    "test_stein_particle_loss"
-    "test_weight_convergence"
 
     # Tests want to download data
     "data_load"
     "test_jsb_chorales"
 
-    # RuntimeWarning: overflow encountered in cast
-    "test_zero_inflated_logits_probs_agree"
-
-    # NameError: unbound axis name: _provenance
-    "test_model_transformation"
-
     # ValueError: compiling computation that requires 2 logical devices, but only 1 XLA devices are available (num_replicas=2)
     "test_chain"
   ];
 
-  disabledTestPaths = [
-    # require jaxns (unpackaged)
-    "test/contrib/test_nested_sampling.py"
-  ];
-
   meta = {
     description = "Library for probabilistic programming with NumPy";
     homepage = "https://num.pyro.ai/";
