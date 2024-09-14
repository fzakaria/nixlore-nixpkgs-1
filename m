From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.ml-dtypes: 0.4.0 -> 0.5.0
Date: Sat, 14 Sep 2024 20:49:45 +0000
Message-ID: <341642.c2351148678@nixpkgs.nixlore.dev>
In-Reply-To: <341642@nixpkgs.nixlore.dev>
References: <341642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341642#issuecomment-2351148678
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, this seems to cause a regression on (aarch64-)darwin: `arviz`'s test crash:
```
============================= test session starts ==============================
platform darwin -- Python 3.11.9, pytest-8.3.2, pluggy-1.5.0
rootdir: /private/tmp/nix-build-python3.11-arviz-0.19.0.drv-0/source
configfile: pytest.ini
collecting ... Fatal Python error: Aborted

Current thread 0x00000001f1510f40 (most recent call first):
  File "/nix/store/3f9483bhw7zsw8dyi73badm1lgaws5i3-python3.11-matplotlib-3.9.1/lib/python3.11/site-packages/matplotlib/backend_bases.py", line 2681 in create_with_canvas
  File "/nix/store/3f9483bhw7zsw8dyi73badm1lgaws5i3-python3.11-matplotlib-3.9.1/lib/python3.11/site-packages/matplotlib/backend_bases.py", line 1797 in new_manager
  File "/nix/store/3f9483bhw7zsw8dyi73badm1lgaws5i3-python3.11-matplotlib-3.9.1/lib/python3.11/site-packages/matplotlib/backend_bases.py", line 3512 in new_figure_manager_given_figure
  File "/nix/store/3f9483bhw7zsw8dyi73badm1lgaws5i3-python3.11-matplotlib-3.9.1/lib/python3.11/site-packages/matplotlib/backend_bases.py", line 3507 in new_figure_manager
  File "/nix/store/3f9483bhw7zsw8dyi73badm1lgaws5i3-python3.11-matplotlib-3.9.1/lib/python3.11/site-packages/matplotlib/pyplot.py", line 550 in new_figure_manager
  File "/nix/store/3f9483bhw7zsw8dyi73badm1lgaws5i3-python3.11-matplotlib-3.9.1/lib/python3.11/site-packages/matplotlib/pyplot.py", line 1027 in figure
  File "/nix/store/3f9483bhw7zsw8dyi73badm1lgaws5i3-python3.11-matplotlib-3.9.1/lib/python3.11/site-packages/matplotlib/pyplot.py", line 1759 in subplots
  File "/private/tmp/nix-build-python3.11-arviz-0.19.0.drv-0/source/arviz/tests/base_tests/test_plots_matplotlib.py", line 139 in <module>
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/assertion/rewrite.py", line 174 in exec_module
  File "<frozen importlib._bootstrap>", line 690 in _load_unlocked
  File "<frozen importlib._bootstrap>", line 1147 in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 1176 in _find_and_load
  File "<frozen importlib._bootstrap>", line 1204 in _gcd_import
  File "/nix/store/sqb1x23n9wzjs9jb3c06cpajhxsmc9j8-python3-3.11.9/lib/python3.11/importlib/__init__.py", line 126 in import_module
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/pathlib.py", line 582 in import_path
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/python.py", line 493 in importtestmodule
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/python.py", line 546 in _getobj
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/python.py", line 284 in obj
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/python.py", line 562 in _register_setup_module_fixture
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/python.py", line 549 in collect
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/runner.py", line 389 in collect
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/runner.py", line 341 in from_call
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/runner.py", line 391 in pytest_make_collect_report
  File "/nix/store/payrwffc5ha4vpm5p3fk8yjvhpx5did3-python3.11-pluggy-1.5.0/lib/python3.11/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/payrwffc5ha4vpm5p3fk8yjvhpx5did3-python3.11-pluggy-1.5.0/lib/python3.11/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/payrwffc5ha4vpm5p3fk8yjvhpx5did3-python3.11-pluggy-1.5.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/runner.py", line 567 in collect_one_node
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/main.py", line 835 in _collect_one_node
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/main.py", line 970 in genitems
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/main.py", line 975 in genitems
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/main.py", line 809 in perform_collect
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/main.py", line 347 in pytest_collection
  File "/nix/store/payrwffc5ha4vpm5p3fk8yjvhpx5did3-python3.11-pluggy-1.5.0/lib/python3.11/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/payrwffc5ha4vpm5p3fk8yjvhpx5did3-python3.11-pluggy-1.5.0/lib/python3.11/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/payrwffc5ha4vpm5p3fk8yjvhpx5did3-python3.11-pluggy-1.5.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/main.py", line 336 in _main
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/payrwffc5ha4vpm5p3fk8yjvhpx5did3-python3.11-pluggy-1.5.0/lib/python3.11/site-packages/pluggy/_callers.py", line 103 in _multicall
  File "/nix/store/payrwffc5ha4vpm5p3fk8yjvhpx5did3-python3.11-pluggy-1.5.0/lib/python3.11/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/payrwffc5ha4vpm5p3fk8yjvhpx5did3-python3.11-pluggy-1.5.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 513 in __call__
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/n41jwprvlfb06lj9sl2g03c7sc8cjvjc-python3.11-pytest-8.3.2/lib/python3.11/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy.core._multiarray_umath, numpy.core._multiarray_tests, numpy.linalg._umath_linalg, numpy.fft._pocketfft_internal, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, numpy.random._sfc64, numpy.random._generator, PIL._imaging, kiwisolver._cext, pandas._libs.tslibs.ccalendar, pandas._libs.tslibs.np_datetime, pandas._libs.tslibs.dtypes, pandas._libs.tslibs.base, pandas._libs.tslibs.nattype, pandas._libs.tslibs.timezones, pandas._libs.tslibs.fields, pandas._libs.tslibs.timedeltas, pandas._libs.tslibs.tzconversion, pandas._libs.tslibs.timestamps, pandas._libs.properties, pandas._libs.tslibs.offsets, pandas._libs.tslibs.strptime, pandas._libs.tslibs.parsing, pandas._libs.tslibs.conversion, pandas._libs.tslibs.period, pandas._libs.tslibs.vectorized, pandas._libs.ops_dispatch, pandas._libs.missing, pandas._libs.hashtable, pandas._libs.algos, pandas._libs.interval, pandas._libs.lib, pandas._libs.ops, pandas._libs.hashing, pandas._libs.arrays, pandas._libs.tslib, pandas._libs.sparse, pandas._libs.internals, pandas._libs.indexing, pandas._libs.index, pandas._libs.writers, pandas._libs.join, pandas._libs.window.aggregations, pandas._libs.window.indexers, pandas._libs.reshape, pandas._libs.groupby, pandas._libs.json, pandas._libs.parsers, pandas._libs.testing, yaml._yaml, scipy._lib._ccallback_c, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_sqrtm_triu, scipy.linalg.cython_blas, scipy.linalg._matfuncs_expm, scipy.linalg._decomp_update, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpack, scipy.sparse.linalg._propack._spropack, scipy.sparse.linalg._propack._dpropack, scipy.sparse.linalg._propack._cpropack, scipy.sparse.linalg._propack._zpropack, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scipy.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, scipy.spatial._ckdtree, scipy._lib.messagestream, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._distance_wrap, scipy.spatial._hausdorff, scipy.special._ufuncs_cxx, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.special._ellip_harm_2, scipy.spatial.transform._rotation, scipy.optimize._group_columns, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._cobyla, scipy.optimize._slsqp, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy.optimize._highs.cython.src._highs_wrapper, scipy.optimize._highs._highs_wrapper, scipy.optimize._highs.cython.src._highs_constants, scipy.optimize._highs._highs_constants, scipy.linalg._interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.optimize._direct, scipy.integrate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.integrate._lsoda, scipy.interpolate._fitpack, scipy.interpolate._dfitpack, scipy.interpolate._bspl, scipy.interpolate._ppoly, scipy.interpolate.interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.special.cython_special, scipy.stats._stats, scipy.stats._biasedurn, scipy.stats._levy_stable.levyst, scipy.stats._stats_pythran, scipy._lib._uarray._uarray, scipy.stats._ansari_swilk_statistics, scipy.stats._sobol, scipy.stats._qmc_cy, scipy.stats._mvn, scipy.stats._rcont.rcont, scipy.stats._unuran.unuran_wrapper, scipy.ndimage._nd_image, _ni_label, scipy.ndimage._ni_label, scipy.fftpack.convolve, scipy.signal._sigtools, scipy.signal._max_len_seq_inner, scipy.signal._upfirdn_apply, scipy.signal._spline, scipy.signal._sosfilt, scipy.signal._spectral, scipy.signal._peak_finding_utils, numba.core.typeconv._typeconv, numba._helperlib, numba._dynfunc, numba._dispatcher, numba.core.runtime._nrt_python, numba.np.ufunc._internal, numba.experimental.jitclass._box, markupsafe._speedups, numcodecs.compat_ext, numcodecs.blosc, numcodecs.zstd, numcodecs.lz4, numcodecs._shuffle, msgpack._cmsgpack, numcodecs.jenkins, numcodecs.vlen, numcodecs.fletcher32, matplotlib.backends._macosx (total: 166)
/nix/store/52qhn5ghi40irxsks1swj28czjd9mp0s-pytest-check-hook/nix-support/setup-hook: line 53: 20127 Abort trap: 6           /nix/store/sqb1x23n9wzjs9jb3c06cpajhxsmc9j8-python3-3.11.9/bin/python3.11 -m pytest -k "not test_plot_ppc_transposed and not test_plot_separation and not test_plot_trace_legend and not test_cov and not test_plot_kde and not test_plot_kde_2d and not test_plot_pair" arviz/tests/base_tests/
```
