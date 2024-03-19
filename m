From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duckdb,python311Packages.duckdb: 0.10.0 -> 0.10.1, add update script
Date: Tue, 19 Mar 2024 12:46:11 +0000
Message-ID: <297147.c2007082922@nixpkgs.nixlore.dev>
In-Reply-To: <297147@nixpkgs.nixlore.dev>
References: <297147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297147#issuecomment-2007082922
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ibis is failing on master even after with a constraint on `sqlglot` and with that constraint removed various tests are failing. shouldn't block this PR given it was a per-existing condition.
```
error: builder for '/nix/store/iqkl0x98v9276d4d15dwc22h1dz01s9m-python3.11-ibis-framework-8.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED ibis/backends/pandas/tests/execution/test_operations.py::test_aggregation_group_by[abs-complex] - FutureWarning: SeriesGroupBy.grouper is deprecated and will be removed in a...
       > FAILED ibis/backends/pandas/tests/execution/test_operations.py::test_aggregation_group_by[exp-simple] - FutureWarning: SeriesGroupBy.grouper is deprecated and will be removed in a...
       > FAILED ibis/backends/pandas/tests/execution/test_operations.py::test_order_by[plain_datetimes_naive-<lambda>-<lambda>-False1] - DeprecationWarning: The truth value of an empty array is ambiguous. Returni...
       > FAILED ibis/backends/pandas/tests/execution/test_operations.py::test_aggregation_group_by[log2-none] - FutureWarning: SeriesGroupBy.grouper is deprecated and will be removed in a...
       > FAILED ibis/backends/pandas/tests/execution/test_structs.py::test_struct_field_series_group_by_value - FutureWarning: SeriesGroupBy.grouper is deprecated and will be removed in a...
       > FAILED ibis/backends/pandas/tests/execution/test_operations.py::test_left_binary_op_gb[1c-mod] - FutureWarning: SeriesGroupBy.grouper is deprecated and will be removed in a...
       > FAILED ibis/backends/pandas/tests/execution/test_operations.py::test_left_binary_op_gb[1c-pow] - FutureWarning: SeriesGroupBy.grouper is deprecated and will be removed in a...
       > FAILED ibis/expr/operations/tests/test_generic.py::test_coerced_to_interval_value - KeyError: 's'
       > ===== 247 failed, 8140 passed, 83 skipped, 819 xfailed in 86.65s (0:01:26) =====
       > /nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
```
