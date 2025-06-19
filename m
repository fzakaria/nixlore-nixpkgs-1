From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apache-beam: relax numpy
Date: Thu, 19 Jun 2025 08:58:06 +0000
Message-ID: <418106.c2987287681@nixpkgs.nixlore.dev>
In-Reply-To: <418106@nixpkgs.nixlore.dev>
References: <418106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418106#issuecomment-2987287681
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418106`
Commit: `23f44b10529ad53516b4403e03ebeb4780dfcc07`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- python312Packages.apache-beam
- python312Packages.apache-beam.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist

---

Error logs: `x86_64-linux`

python312Packages.apache-beam
<pre>
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

apache_beam/dataframe/io_test.py::IOTest::test_windowed_write
  /nix/store/cwq51xigv3wwdlxlxahh1hnh4a1593qw-python3.12-apache-beam-2.65.0/lib/python3.12/site-packages/apache_beam/dataframe/io_test.py:402: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    f'{datetime.utcfromtimestamp(0).isoformat()}*')

apache_beam/dataframe/io_test.py::IOTest::test_windowed_write
  /nix/store/cwq51xigv3wwdlxlxahh1hnh4a1593qw-python3.12-apache-beam-2.65.0/lib/python3.12/site-packages/apache_beam/dataframe/io_test.py:409: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    f'{datetime.utcfromtimestamp(10).isoformat()}*')

apache_beam/ml/anomaly/univariate/quantile_test.py: 12 warnings
  /nix/store/cwq51xigv3wwdlxlxahh1hnh4a1593qw-python3.12-apache-beam-2.65.0/lib/python3.12/site-packages/apache_beam/ml/anomaly/univariate/quantile.py:192: UserWarning: Quantile trackers should not be used in production due to the unbounded memory consumption.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED apache_beam/runners/worker/data_sampler_test.py::DataSamplerTest::test_samples_all_with_both_experiments - AssertionError: False is not true
FAILED apache_beam/runners/worker/data_sampler_test.py::DataSamplerTest::test_only_sample_exceptions - IndexError: list index out of range
=== 2 failed, 3382 passed, 1022 skipped, 4102 warnings in 168.43s (0:02:48) ====</pre>

python313Packages.apache-beam
<pre>          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/nix/store/586d5sqcn7ranpl082qii2c5a1496mzy-python3.13-apache-beam-2.65.0/lib/python3.13/site-packages/apache_beam/runners/portability/fn_api_runner/fn_runner.py", line 207, in run_via_runner_api
      self._check_requirements(pipeline_proto)
      ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
    File "/nix/store/586d5sqcn7ranpl082qii2c5a1496mzy-python3.13-apache-beam-2.65.0/lib/python3.13/site-packages/apache_beam/runners/portability/fn_api_runner/fn_runner.py", line 367, in _check_requirements
      raise ValueError(
          'Unable to run pipeline with requirement: %s' % requirement)
  ValueError: Unable to run pipeline with requirement: unsupported_requirement

    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

apache_beam/ml/anomaly/univariate/quantile_test.py: 12 warnings
  /nix/store/586d5sqcn7ranpl082qii2c5a1496mzy-python3.13-apache-beam-2.65.0/lib/python3.13/site-packages/apache_beam/ml/anomaly/univariate/quantile.py:192: UserWarning: Quantile trackers should not be used in production due to the unbounded memory consumption.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED apache_beam/runners/worker/data_sampler_test.py::DataSamplerTest::test_only_sample_exceptions - IndexError: list index out of range
FAILED apache_beam/runners/worker/data_sampler_test.py::DataSamplerTest::test_samples_all_with_both_experiments - AssertionError: False is not true
=== 2 failed, 3334 passed, 1021 skipped, 4117 warnings in 135.22s (0:02:15) ====</pre>

---

Error logs: `x86_64-darwin`

python312Packages.apache-beam
<pre>      raise ValueError(
  ValueError: Unable to run pipeline with requirement: unsupported_requirement

    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

apache_beam/runners/worker/worker_status_test.py::FnApiWorkerStatusHandlerTest::test_generate_error
apache_beam/runners/worker/worker_status_test.py::FnApiWorkerStatusHandlerTest::test_log_lull_in_bundle_processor
apache_beam/runners/worker/worker_status_test.py::FnApiWorkerStatusHandlerTest::test_send_status_response
  /nix/store/i1z250r4430xbxnyx61d4576mqsap64l-python3.12-apache-beam-2.65.0/lib/python3.12/site-packages/apache_beam/runners/worker/worker_status_test.py:48: DeprecationWarning: notifyAll() is deprecated, use notify_all() instead
    self.finished.notifyAll()

apache_beam/ml/anomaly/univariate/quantile_test.py: 12 warnings
  /nix/store/i1z250r4430xbxnyx61d4576mqsap64l-python3.12-apache-beam-2.65.0/lib/python3.12/site-packages/apache_beam/ml/anomaly/univariate/quantile.py:192: UserWarning: Quantile trackers should not be used in production due to the unbounded memory consumption.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED apache_beam/runners/worker/data_sampler_test.py::DataSamplerTest::test_only_sample_exceptions - IndexError: list index out of range
FAILED apache_beam/runners/worker/data_sampler_test.py::DataSamplerTest::test_samples_all_with_both_experiments - AssertionError: False is not true
=== 2 failed, 3375 passed, 1022 skipped, 1763 warnings in 1072.23s (0:17:52) ===</pre>

python313Packages.apache-beam
<pre>    File "/nix/store/1qmcrl498gyml5gqfzhzgk7kaphpg3ix-python3.13-apache-beam-2.65.0/lib/python3.13/site-packages/apache_beam/runners/portability/local_job_service.py", line 317, in _invoke_runner
      provision_info=self._provision_info).run_via_runner_api(
                                           ~~~~~~~~~~~~~~~~~~^
          self._pipeline_proto, self.pipeline_options())
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File "/nix/store/1qmcrl498gyml5gqfzhzgk7kaphpg3ix-python3.13-apache-beam-2.65.0/lib/python3.13/site-packages/apache_beam/runners/portability/fn_api_runner/fn_runner.py", line 207, in run_via_runner_api
      self._check_requirements(pipeline_proto)
      ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^
    File "/nix/store/1qmcrl498gyml5gqfzhzgk7kaphpg3ix-python3.13-apache-beam-2.65.0/lib/python3.13/site-packages/apache_beam/runners/portability/fn_api_runner/fn_runner.py", line 367, in _check_requirements
      raise ValueError(
          'Unable to run pipeline with requirement: %s' % requirement)
  ValueError: Unable to run pipeline with requirement: unsupported_requirement

    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED apache_beam/runners/worker/data_sampler_test.py::DataSamplerTest::test_only_sample_exceptions - IndexError: list index out of range
FAILED apache_beam/runners/worker/data_sampler_test.py::DataSamplerTest::test_samples_all_with_both_experiments - AssertionError: False is not true
=== 2 failed, 3327 passed, 1021 skipped, 1771 warnings in 903.78s (0:15:03) ====</pre>
