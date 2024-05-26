From: "acuteaura" <acuteaura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python311Packages.hypothesis` build failure on x86_64-linux as of `a971794a`
Date: Sun, 26 May 2024 11:40:31 +0000
Message-ID: <287911.c2132188604@nixpkgs.nixlore.dev>
In-Reply-To: <287911@nixpkgs.nixlore.dev>
References: <287911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287911#issuecomment-2132188604
X-GitHub-Login: acuteaura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue in unstable as of today (a8695cbd09a7ecf3376bd62c798b9864d20f86ee), rerun often fixes it, but the tests are very unstable and take a long time. Can we not run them?

```
error: builder for '/nix/store/kc15pvx9gw2hp0p9mlyqfmf2w3d8ix81-python3.11-hypothesis-6.100.1.drv' failed with exit code 1;
       last 25 log lines:
       > ============================= slowest 20 durations =============================
       > 219.11s call     hypothesis-python/tests/cover/test_stateful.py::test_removes_needless_steps
       > 175.33s call     hypothesis-python/tests/cover/test_health_checks.py::test_does_not_trigger_health_check_when_most_examples_are_small
       > 71.63s call     hypothesis-python/tests/cover/test_testdecorators.py::test_float_addition_is_associative
       > 64.08s call     hypothesis-python/tests/cover/test_observability.py::test_observability
       > 58.45s call     hypothesis-python/tests/cover/test_sampled_from.py::test_efficient_sets_of_samples_with_chained_transformations
       > 48.18s call     hypothesis-python/tests/cover/test_stateful.py::test_saves_failing_example_in_database
       > 42.97s call     hypothesis-python/tests/cover/test_composite.py::test_can_shrink_matrices_with_length_param
       > 42.36s call     hypothesis-python/tests/cover/test_randoms.py::test_seeding_to_different_values_does_not_synchronize[True]
       > 41.21s call     hypothesis-python/tests/cover/test_database_backend.py::TestGADReads::runTest
       > 39.35s call     hypothesis-python/tests/cover/test_regex.py::test_negative_lookbehind
       > 38.85s call     hypothesis-python/tests/cover/test_regressions.py::test_regression_issue_1230
       > 37.44s call     hypothesis-python/tests/cover/test_sampled_from.py::test_efficient_lists_of_tuples_first_element_sampled_from
       > 36.79s call     hypothesis-python/tests/cover/test_regex.py::test_fullmatch_generates_example[[ab]*-aBb]
       > 36.53s call     hypothesis-python/tests/cover/test_randoms.py::test_unrelated_calls_desynchronizes[True]
       > 36.00s call     hypothesis-python/tests/cover/test_stateful.py::TestMachineUsingMultiple::runTest
       > 33.67s call     hypothesis-python/tests/cover/test_lookup.py::test_hashable_type_unhashable_value
       > 33.33s call     hypothesis-python/tests/cover/test_sampled_from.py::test_efficient_sets_of_samples_with_chained_transformations_slow_path
       > 32.97s call     hypothesis-python/tests/cover/test_regex.py::test_negative_lookahead
       > 32.44s call     hypothesis-python/tests/cover/test_testdecorators.py::test_str_addition_is_commutative
       > 32.34s call     hypothesis-python/tests/cover/test_statistical_events.py::test_stateful_with_one_of_bundles_states_are_deduped
       > =========================== short test summary info ============================
       > FAILED tests/cover/test_stateful.py::test_can_run_with_no_db - hypothesis.errors.FailedHealthCheck: Data generation is extremely slow: Onl...
       > ======= 1 failed, 3231 passed, 4 skipped, 1 xfailed in 455.64s (0:07:35) =======
       > /nix/store/00j6q7yfcwf5ic46rz9amrfgv5sjrnhh-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
```
