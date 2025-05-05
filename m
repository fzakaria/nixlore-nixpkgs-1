From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] canaille: 0.0.57 -> 0.0.74
Date: Mon, 05 May 2025 10:11:10 +0000
Message-ID: <402797.c2850529301@nixpkgs.nixlore.dev>
In-Reply-To: <402797@nixpkgs.nixlore.dev>
References: <402797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402797#issuecomment-2850529301
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

flask-alembic doesn't work with 3.13 yet, but we only need 3.12 for canaille (for now). I openend https://github.com/pallets-eco/flask-alembic/issues/47 and marked it as broken for 3.13.

I was able to reproduce the `weaviate-client` build failures on my Asahi MacBook:
```
pytest flags: -m pytest -k not\ \(test_bearer_token\)\ and\ not\ \(test_auth_header_with_catchall_proxy\)\ and\ not\ \(test_token_refresh_timeout\)\ and\ not\ \(test_with_simple_auth_no_oidc_via_api_key\)\ and\ not\ \(test_client_with_extra_options\) test mock_tests
/nix/store/bpbyc25gjaiid47a6l0s2mna582mjngv-python3.12-pytest-asyncio-0.26.0/lib/python3.12/site-packages/pytest_asyncio/plugin.py:217: PytestDeprecationWarning: The configuration option "asyncio_default_fixture_loop_scope" is unset.
The event loop scope for asynchronous fixtures will default to the fixture caching scope. Future versions of pytest-asyncio will default the loop scope for asynchronous fixtures to function scope. Set the default fixture loop scope explicitly in order to avoid unexpected behavior in the future. Valid fixture loop scopes are: "function", "class", "module", "package", "session"

  warnings.warn(PytestDeprecationWarning(_DEFAULT_FIXTURE_LOOP_SCOPE_UNSET))
============================= test session starts ==============================
platform linux -- Python 3.12.9, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source
configfile: pytest.ini
plugins: pytest_httpserver-1.1.2, asyncio-0.26.0, anyio-4.9.0, flaky-3.8.1, hypothesis-6.130.5, Faker-37.1.0, time-machine-2.16.0
asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ... Fatal Python error: Aborted

Current thread 0x0000fffff7fb4e80 (most recent call first):
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 1293 in create_module
  File "<frozen importlib._bootstrap>", line 813 in module_from_spec
  File "<frozen importlib._bootstrap>", line 921 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/nix/store/k1ii2djdn9gajqdvi8g01s5riildb4yq-python3.12-polars-1.27.1/lib/python3.12/site-packages/polars/__init__.py", line 24 in <module>
  File "<frozen importlib._bootstrap>", line 488 in _call_with_frames_removed
  File "<frozen importlib._bootstrap_external>", line 999 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "/build/source/test/collection/test_validator.py", line 5 in <module>
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/assertion/rewrite.py", line 185 in exec_module
  File "<frozen importlib._bootstrap>", line 935 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1331 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1360 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1387 in _gcd_import
  File "/nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/lib/python3.12/importlib/__init__.py", line 90 in import_module
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/pathlib.py", line 587 in import_path
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py", line 493 in importtestmodule
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py", line 546 in _getobj
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/python.py", line 284 in obj
  File "/nix/store/bpbyc25gjaiid47a6l0s2mna582mjngv-python3.12-pytest-asyncio-0.26.0/lib/python3.12/site-packages/pytest_asyncio/plugin.py", line 754 in _patched_collect
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 389 in collect
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 341 in from_call
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 391 in pytest_make_collect_report
  File "/nix/store/zqprw0jpynlji2251rndhp60ql0yimkz-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/zqprw0jpynlji2251rndhp60ql0yimkz-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/zqprw0jpynlji2251rndhp60ql0yimkz-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/runner.py", line 567 in collect_one_node
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 835 in _collect_one_node
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 970 in genitems
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 975 in genitems
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 975 in genitems
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 809 in perform_collect
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 347 in pytest_collection
  File "/nix/store/zqprw0jpynlji2251rndhp60ql0yimkz-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/zqprw0jpynlji2251rndhp60ql0yimkz-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/zqprw0jpynlji2251rndhp60ql0yimkz-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 336 in _main
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/zqprw0jpynlji2251rndhp60ql0yimkz-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/zqprw0jpynlji2251rndhp60ql0yimkz-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/zqprw0jpynlji2251rndhp60ql0yimkz-python3.12-pluggy-1.5.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/vcll1kfpf7gyzzcqbg8068awdw0gbgc6-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: markupsafe._speedups, _time_machine, grpc._cython.cygrpc, google._upb._message, _cffi_backend, numpy._core._multiarray_umath, numpy.linalg._umath_linalg, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, numpy.random._sfc64, numpy.random._generator, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing (total: 56)
/nix/store/8sz8w1lx8plk82cii8w785z3r8in08xr-pytest-check-hook/nix-support/setup-hook: line 23:   894 Aborted                 (core dumped) /nix/store/ic0fd07z8wg57idmw7q7iy7dc7md6x72-python3-3.12.9/bin/python3.12 "${flagsArray[@]}"
```
I cannot reproduce them with x86_64-linux, and cannot reproduce them on a aarch64-linux with 4K pagesize, so I assume it's some pagesize-related issue, but definitely out of scope for this PR.

So nixpkgs-review on a 4K aarch64-linux machine or x86_64-linux machine should come back clean, and this is good to merge.
