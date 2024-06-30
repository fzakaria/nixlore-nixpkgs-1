From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Jax fixes
Date: Sun, 30 Jun 2024 18:46:42 +0000
Message-ID: <323154.rc1660232746@nixpkgs.nixlore.dev>
In-Reply-To: <323154.rc1659412996@nixpkgs.nixlore.dev>
References: <323154@nixpkgs.nixlore.dev> <323154.rc1659412996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323154#discussion_r1660232746
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -130,10 +127,14 @@ buildPythonPackage rec {
>        "testQdwhWithOnRankDeficientInput5"
>      ];
>  
> -  disabledTestPaths = lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
> +  disabledTestPaths = [
> +    # Segmentation fault

```
python3.11-jax> sssssssssssssssssssssssssssss.Fatal Python error: Segmentation fault
python3.11-jax> Thread 0x00007ffff6bff6c0 (most recent call first):
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 534 in read
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 567 in from_io
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 1160 in _thread_receiver
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 341 in run
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 411 in _perform_spawn
python3.11-jax> Thread 0x00007ffff7eae740 (most recent call first):
python3.11-jax>   File "/build/source/jax/_src/interpreters/pxla.py", line 1185 in __call__
python3.11-jax>   File "/build/source/jax/_src/profiler.py", line 335 in wrapper
python3.11-jax>   File "/build/source/jax/_src/pjit.py", line 1462 in _pjit_call_impl_python
python3.11-jax>   File "/build/source/jax/_src/pjit.py", line 1508 in call_impl_cache_miss
python3.11-jax>   File "/build/source/jax/_src/pjit.py", line 1525 in _pjit_call_impl
python3.11-jax>   File "/build/source/jax/_src/core.py", line 879 in process_primitive
python3.11-jax>   File "/build/source/jax/_src/core.py", line 391 in bind_with_trace
python3.11-jax>   File "/build/source/jax/_src/core.py", line 2789 in bind
python3.11-jax>   File "/build/source/jax/_src/pjit.py", line 1745 in _pjit_batcher
python3.11-jax>   File "/build/source/jax/_src/interpreters/batching.py", line 433 in process_primitive
python3.11-jax>   File "/build/source/jax/_src/core.py", line 391 in bind_with_trace
python3.11-jax>   File "/build/source/jax/_src/core.py", line 2789 in bind
python3.11-jax>   File "/build/source/jax/_src/pjit.py", line 181 in _python_pjit_helper
python3.11-jax>   File "/build/source/jax/_src/pjit.py", line 304 in cache_miss
python3.11-jax>   File "/build/source/jax/_src/traceback_util.py", line 179 in reraise_with_filtered_traceback
python3.11-jax>   File "/build/source/jax/_src/scipy/linalg.py", line 477 in eigh
python3.11-jax>   File "/build/source/jax/_src/linear_util.py", line 192 in call_wrapped
python3.11-jax>   File "/build/source/jax/_src/api.py", line 1214 in vmap_f
python3.11-jax>   File "/build/source/jax/_src/traceback_util.py", line 179 in reraise_with_filtered_traceback
python3.11-jax>   File "/build/source/tests/linalg_test.py", line 568 in testEighBatching
python3.11-jax>   File "/nix/store/bz8980qcci1rzicwg8ll0i8k0zqk5y1b-python3.11-absl-py-2.1.0/lib/python3.11/site-packages/absl/testing/parameterized.py", line 319 in bound_param_test
python3.11-jax>   File "/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/unittest/case.py", line 579 in _callTestMethod
python3.11-jax>   File "/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/unittest/case.py", line 623 in run
python3.11-jax>   File "/nix/store/6b1fqdwb3g56j5pazv8zkx9qd0mv3wiz-python3-3.11.9/lib/python3.11/unittest/case.py", line 678 in __call__
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/unittest.py", line 321 in runtest
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 172 in pytest_runtest_call
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py", line 102 in _multicall
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py", line 119 in _hookexec
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 240 in <lambda>
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 340 in from_call
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 239 in call_and_report
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 134 in runtestprotocol
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/runner.py", line 115 in pytest_runtest_protocol
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py", line 102 in _multicall
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py", line 119 in _hookexec
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
python3.11-jax>   File "/nix/store/hcb91kq4vchiax4ljvj4nj0azs5hx6d9-python3.11-pytest-xdist-3.5.0/lib/python3.11/site-packages/xdist/remote.py", line 174 in run_one_test
python3.11-jax>   File "/nix/store/hcb91kq4vchiax4ljvj4nj0azs5hx6d9-python3.11-pytest-xdist-3.5.0/lib/python3.11/site-packages/xdist/remote.py", line 157 in pytest_runtestloop
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py", line 102 in _multicall
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py", line 119 in _hookexec
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/main.py", line 339 in _main
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/main.py", line 285 in wrap_session
python3.11-jax>   File "/nix/store/8qyy6cj0w77g2n6rjp674fv7sjxm4xw1-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/main.py", line 332 in pytest_cmdline_main
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_callers.py", line 102 in _multicall
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_manager.py", line 119 in _hookexec
python3.11-jax>   File "/nix/store/4rbwjxqk4vh2k2rr7cmdv09rfka5bq0p-python3.11-pluggy-1.4.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 501 in __call__
python3.11-jax>   File "/nix/store/hcb91kq4vchiax4ljvj4nj0azs5hx6d9-python3.11-pytest-xdist-3.5.0/lib/python3.11/site-packages/xdist/remote.py", line 355 in <module>
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 1291 in executetask
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 341 in run
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 411 in _perform_spawn
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 389 in integrate_as_primary_thread
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 1273 in serve
python3.11-jax>   File "/nix/store/4s1y6idpq695dyja9br66yhcfnpp75zw-python3.11-execnet-2.1.1/lib/python3.11/site-packages/execnet/gateway_base.py", line 1806 in serve
python3.11-jax>   File "<string>", line 8 in <module>
python3.11-jax>   File "<string>", line 1 in <module>
python3.11-jax> Extension modules: numpy.core._multiarray_umath, numpy.core._multiarray_tests, numpy.linalg._umath_linalg, numpy.fft._pocketfft_internal, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._mt19937, numpy.random.mtrand, numpy.random._philox, numpy.random._pcg64, numpy.random._sfc64, numpy.random._generator, jaxlib.cpu_feature_guard, PIL._imaging, scipy._lib._ccallback_c, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_sqrtm_triu, scipy.linalg.cython_blas, scipy.linalg._matfuncs_expm, scipy.linalg._decomp_update, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpack, scipy.sparse.linalg._propack._spropack, scipy.sparse.linalg._propack._dpropack, scipy.sparse.linalg._propack._cpropack, scipy.sparse.linalg._propack._zpropack, scipy.sparse.csgraph._tools, scipy.sparse.csgraph._shortest_path, scipy.sparse.csgraph._traversal, scipy.sparse.csgraph._min_spanning_tree, scipy.sparse.csgraph._flow, scipy.sparse.csgraph._matching, scipy.sparse.csgraph._reordering, scipy.special._ufuncs_cxx, scipy.special._cdflib, scipy.special._ufuncs, scipy.special._specfun, scipy.special._comb, scipy.special._ellip_harm_2, scipy.integrate._odepack, scipy.integrate._quadpack, scipy.integrate._vode, scipy.integrate._dop, scipy.integrate._lsoda, scipy.optimize._minpack2, scipy.optimize._group_columns, scipy._lib.messagestream, scipy.optimize._trlib._trlib, scipy.optimize._lbfgsb, _moduleTNC, scipy.optimize._moduleTNC, scipy.optimize._cobyla, scipy.optimize._slsqp, scipy.optimize._minpack, scipy.optimize._lsq.givens_elimination, scipy.optimize._zeros, scipy.optimize._highs.cython.src._highs_wrapper, scipy.optimize._highs._highs_wrapper, scipy.optimize._highs.cython.src._highs_constants, scipy.optimize._highs._highs_constants, scipy.linalg._interpolative, scipy.optimize._bglu_dense, scipy.optimize._lsap, scipy.spatial._ckdtree, scipy.spatial._qhull, scipy.spatial._voronoi, scipy.spatial._distance_wrap, scipy.spatial._hausdorff, scipy.spatial.transform._rotation, scipy.optimize._direct, scipy.cluster._vq, scipy.cluster._hierarchy, scipy.cluster._optimal_leaf_ordering, scipy.ndimage._nd_image, _ni_label, scipy.ndimage._ni_label, scipy.special.cython_special, scipy.stats._stats, scipy.stats.beta_ufunc, scipy.stats._boost.beta_ufunc, scipy.stats.binom_ufunc, scipy.stats._boost.binom_ufunc, scipy.stats.nbinom_ufunc, scipy.stats._boost.nbinom_ufunc, scipy.stats.hypergeom_ufunc, scipy.stats._boost.hypergeom_ufunc, scipy.stats.ncf_ufunc, scipy.stats._boost.ncf_ufunc, scipy.stats.ncx2_ufunc, scipy.stats._boost.ncx2_ufunc, scipy.stats.nct_ufunc, scipy.stats._boost.nct_ufunc, scipy.stats.skewnorm_ufunc, scipy.stats._boost.skewnorm_ufunc, scipy.stats.invgauss_ufunc, scipy.stats._boost.invgauss_ufunc, scipy.interpolate._fitpack, scipy.interpolate.dfitpack, scipy.interpolate._bspl, scipy.interpolate._ppoly, scipy.interpolate.interpnd, scipy.interpolate._rbfinterp_pythran, scipy.interpolate._rgi_cython, scipy.stats._biasedurn, scipy.stats._levy_stable.levyst, scipy.stats._stats_pythran, scipy._lib._uarray._uarray, scipy.stats._ansari_swilk_statistics, scipy.stats._sobol, scipy.stats._qmc_cy, scipy.stats._mvn, scipy.stats._rcont.rcont, scipy.stats._unuran.unuran_wrapper, scipy.signal._sigtools, scipy.signal._max_len_seq_inner, scipy.signal._upfirdn_apply, scipy.signal._spline, scipy.signal._sosfilt, scipy.signal._spectral, scipy.signal._peak_finding_utils (total: 129)
python3.11-jax> ................[gw3] node down: Not properly terminated
```
