From: "jadewilk" <jadewilk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.mlxtend
Date: Sun, 09 Mar 2025 01:22:21 +0000
Message-ID: <388339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388339
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build `python3Packages.mlxtend`
49 test failures during `pytestCheckPhase`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/291856755

### Relevant log output

```console
=========================== short test summary info ============================
FAILED mlxtend/classifier/tests/test_ensemble_vote_classifier.py::test_EnsembleVoteClassifier - assert np.float64(0.85) == 0.94
FAILED mlxtend/classifier/tests/test_ensemble_vote_classifier.py::test_EnsembleVoteClassifier_weights - assert np.float64(0.87) == 0.93
FAILED mlxtend/classifier/tests/test_ensemble_vote_classifier.py::test_EnsembleVoteClassifier_gridsearch - AssertionError: assert [np.float64(0...float64(0.93)] == [0.95, 0.96, 0.96,...
FAILED mlxtend/classifier/tests/test_ensemble_vote_classifier.py::test_classifier_gridsearch - assert 3 == 2
FAILED mlxtend/classifier/tests/test_ensemble_vote_classifier.py::test_string_labels_numpy_array - assert np.float64(0.85) == 0.94
FAILED mlxtend/classifier/tests/test_ensemble_vote_classifier.py::test_string_labels_python_list - assert np.float64(0.85) == 0.94
FAILED mlxtend/classifier/tests/test_stacking_classifier.py::test_StackingClassifier - AssertionError: np.float64(0.74)
FAILED mlxtend/classifier/tests/test_stacking_classifier.py::test_StackingClassifier_proba_avg_1 - AssertionError: np.float64(0.9)
FAILED mlxtend/classifier/tests/test_stacking_classifier.py::test_StackingClassifier_proba_concat_1 - AssertionError: np.float64(0.91)
FAILED mlxtend/classifier/tests/test_stacking_classifier.py::test_gridsearch - AssertionError: [np.float64(0.73), np.float64(0.73), np.float64(0.91), np.f...
FAILED mlxtend/classifier/tests/test_stacking_classifier.py::test_use_probas - AssertionError: np.float64(0.91)
FAILED mlxtend/classifier/tests/test_stacking_classifier.py::test_use_features_in_secondary_predict - AssertionError: np.float64(0.92)
FAILED mlxtend/classifier/tests/test_stacking_classifier.py::test_use_features_in_secondary_sparse_input_predict - AssertionError: np.float64(0.9)
FAILED mlxtend/classifier/tests/test_stacking_classifier.py::test_decision_function - AssertionError: Score is out of the allowed range.
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_StackingCVClassifier - ValueError: 
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_use_clones - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_sample_weight - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_no_weight_support_with_no_weight - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_StackingClassifier_proba - ValueError: 
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_gridsearch - ValueError: 
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_gridsearch_enumerate_names - ValueError: 
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_use_probas - ValueError: 
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_use_features_in_secondary - ValueError: 
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_do_not_stratify - ValueError: 
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_cross_validation_technique - ValueError: 
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_verbose - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_classifier_gridsearch - ValueError: 
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_train_meta_features_ - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_predict_meta_features - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_meta_feat_reordering - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_sparse_inputs - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_sparse_inputs_with_features_in_secondary - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_StackingClassifier_drop_proba_col - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_works_with_df_if_fold_indexes_missing - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/classifier/tests/test_stacking_cv_classifier.py::test_decision_function - ValueError: 
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_different_models - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_use_features_in_secondary - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_multivariate - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_multivariate_class - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_internals - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_gridsearch_numerate_regr - ValueError: 
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_regressor_gridsearch - ValueError: 
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_predict_meta_features - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_train_meta_features_ - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_sparse_matrix_inputs - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_sparse_matrix_inputs_with_features_in_secondary - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_sample_weight - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_weight_ones - TypeError: got an unexpected keyword argument 'fit_params'
FAILED mlxtend/regressor/tests/test_stacking_cv_regression.py::test_weight_unsupported_with_no_weight - TypeError: got an unexpected keyword argument 'fit_params'
== 49 failed, 596 passed, 1 skipped, 30 deselected, 18312 warnings in 55.03s ===
```

### Additional context

_No response_

### System metadata

```
- system: `"x86_64-linux"`
- host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05pre-git`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.25.5`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/gbvafd2vji5gy46210ri488asgn296hp-source`
```

### Notify maintainers

@evax
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388339
