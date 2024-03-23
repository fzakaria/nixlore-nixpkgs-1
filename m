From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python311Packages.hypothesis` build failure on x86_64-linux as of `a971794a`
Date: Sat, 23 Mar 2024 13:36:07 +0000
Message-ID: <287911.c2016497457@nixpkgs.nixlore.dev>
In-Reply-To: <287911@nixpkgs.nixlore.dev>
References: <287911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287911#issuecomment-2016497457
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue appeared again somewhere between b06025f1533a1e07b6db3e75151caa155d1c7eb3 and 20f77aa09916374aa3141cbc605c955626762c9a. It fails the tests with the following errors:
```
----------------------------- Captured stdout call -----------------------------
You can add @seed(133125323618896517682633981829818223424) to this test or run pytest with --hypothesis-seed=133125323618896517682633981829818223424 to reproduce this failure.
============================= slowest 20 durations =============================
54.16s call     hypothesis-python/tests/cover/test_health_checks.py::test_does_not_trigger_health_check_when_most_examples_are_small
33.73s call     hypothesis-python/tests/cover/test_composite.py::test_can_shrink_matrices_with_length_param
20.84s call     hypothesis-python/tests/cover/test_stateful.py::test_removes_needless_steps
17.24s call     hypothesis-python/tests/cover/test_database_backend.py::TestGADReads::runTest
15.22s call     hypothesis-python/tests/cover/test_stateful.py::test_can_run_with_no_db
13.63s call     hypothesis-python/tests/cover/test_stateful.py::test_saves_failing_example_in_database
9.52s call     hypothesis-python/tests/cover/test_sampled_from.py::test_efficient_sets_of_samples_with_chained_transformations
8.46s call     hypothesis-python/tests/cover/test_testdecorators.py::test_bytes_addition_is_commutative
8.27s call     hypothesis-python/tests/cover/test_stateful.py::TestMachineUsingMultiple::runTest
8.11s call     hypothesis-python/tests/cover/test_regex.py::test_negative_lookbehind
7.75s call     hypothesis-python/tests/cover/test_regex.py::test_negative_lookahead
7.54s call     hypothesis-python/tests/cover/test_statistical_events.py::test_stateful_states_are_deduped
7.49s call     hypothesis-python/tests/cover/test_regex.py::test_fullmatch_generates_example[[ab]*-aBb]
7.26s call     hypothesis-python/tests/cover/test_flakiness.py::test_failure_sequence_inducing
6.72s call     hypothesis-python/tests/cover/test_testdecorators.py::test_float_addition_is_associative
6.59s call     hypothesis-python/tests/cover/test_regressions.py::test_regression_issue_1230
6.28s call     hypothesis-python/tests/cover/test_statistical_events.py::test_stateful_with_one_of_bundles_states_are_deduped
5.74s call     hypothesis-python/tests/cover/test_sampled_from.py::test_efficient_sets_of_samples_with_chained_transformations_slow_path
5.59s call     hypothesis-python/tests/cover/test_randoms.py::test_seeding_to_different_values_does_not_synchronize[True]
5.28s call     hypothesis-python/tests/cover/test_randoms.py::test_unrelated_calls_desynchronizes[True]
=========================== short test summary info ============================
FAILED tests/cover/test_observability.py::test_observability - IndexError: -1
FAILED tests/cover/test_observability.py::test_assume_has_status_reason - IndexError: -1
FAILED tests/cover/test_observability.py::test_observability_captures_stateful_reprs - IndexError: -1
======= 3 failed, 3220 passed, 3 skipped, 1 xfailed in 92.83s (0:01:32) ========
/nix/store/c8dj731bkcdzhgrpawhc8qvdgls4xfjv-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
```
Please keep in mind that this is breaking NumPy.
