From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.numpyro: 0.15.2 -> 0.15.3
Date: Sun, 22 Sep 2024 17:30:50 +0000
Message-ID: <342734.c2366884227@nixpkgs.nixlore.dev>
In-Reply-To: <342734@nixpkgs.nixlore.dev>
References: <342734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342734#issuecomment-2366884227
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on 3 machines it broke, on one it succeeded, here are the logs

```
numpyro> FAILED test/contrib/test_enum_elbo.py::test_guide_plate_contraction
numpyro> FAILED test/infer/test_autoguide.py::test_beta_bernoulli[AutoGuideList]
numpyro> FAILED test/infer/test_hmc_util.py::test_gaussian_subposterior[True-consensus]
numpyro> FAILED test/infer/test_mcmc.py::test_SA_chain_gradient_free[2]
numpyro> FAILED test/infer/test_reparam.py::test_loc_scale[1-Normal-1.0-(3, 2)]
numpyro> FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[SA]
numpyro> FAILED test/infer/test_svi.py::test_renyi_nonnested_plates
numpyro> FAILED test/infer/test_svi.py::test_tracegraph_gaussian_chain[5-6000-0.003-0.05-0.6]
numpyro> FAILED test/infer/test_mcmc.py::test_chain[parallel-True]
numpyro> FAILED test/infer/test_autoguide.py::test_autosldais
numpyro> FAILED test/infer/test_autoguide.py::test_logistic_regression[Trace_ELBO-AutoLaplaceApproximation]
numpyro> FAILED test/infer/test_mcmc.py::test_chain[vectorized-False]
numpyro> FAILED test/infer/test_mcmc.py::test_beta_bernoulli_x64[NUTS]
numpyro> FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]
numpyro> FAILED test/infer/test_hmc_util.py::test_welford_covariance[False-True-True]
```

```
numpyro> FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[BarkerMH]
numpyro> FAILED test/infer/test_svi.py::test_beta_bernoulli[optimizer0-elbo1]
numpyro> FAILED test/infer/test_infer_util.py::test_predictive[True]
numpyro> FAILED test/test_nn.py::test_masks[1-1-6]
numpyro> FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]
```

```
numpyro> FAILED test/contrib/test_enum_elbo.py::test_guide_plate_contraction
numpyro> FAILED test/infer/test_infer_util.py::test_initialize_model_change_point[init_to_median]
numpyro> FAILED test/infer/test_autoguide.py::test_beta_bernoulli[AutoGuideList]
numpyro> FAILED test/infer/test_hmc_gibbs.py::test_hmcecs_normal_normal[2-50-2-NUTS]
numpyro> FAILED test/infer/test_mcmc.py::test_chain[parallel-False]
numpyro> FAILED test/infer/test_infer_util.py::test_initialize_model_change_point[init_strategy0]
numpyro> FAILED test/infer/test_svi.py::test_vectorized_particle
numpyro> FAILED test/test_handlers.py::test_plate[model_subsample_1]
numpyro> FAILED test/infer/test_autoguide.py::test_autosldais
numpyro> FAILED test/infer/test_svi.py::test_mutable_state[Trace_ELBO-10-False]
numpyro> FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[SA]
numpyro> FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[AIES]
numpyro> FAILED test/infer/test_mcmc.py::test_logistic_regression_x64[ESS]
```
