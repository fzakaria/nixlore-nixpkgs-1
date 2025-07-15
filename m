From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnuradio
Date: Tue, 15 Jul 2025 15:14:13 +0000
Message-ID: <425465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425465
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce
```
nix-shell -p gnuradio
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
.....................s.................................................. [ 97%]
......s.s.s.s..s..s.s............sssssssssssssssssssssssssssssssssssssss [ 97%]
sssssssssssssssssssssssssssss.ssssssssssssssssssssssssssssssssssssss.... [ 97%]
....s.s.ssss............................................................ [ 97%]
......................................s.ssssssss.sss.................s.. [ 97%]
..................................s..ss...sssssss.sss..s................ [ 97%]
...................................................s.................... [ 98%]
........................................................................ [ 98%]
.............................................................s.......... [ 98%]
........................................................................ [ 98%]
.....................................................ss................. [ 98%]
..............................ss........................................ [ 98%]
...............................ss.....................................ss [ 98%]
sss.......ss........................................s........ss......... [ 98%]
......................sss..s...ss......................ssssss........... [ 98%]
.....................x.s.s......x....................................... [ 98%]
.............x.......................................................... [ 98%]
..................................ss.................................... [ 99%]
........................................................................ [ 99%]
........................................................................ [ 99%]
......................s................................................. [ 99%]
...................................................................s.... [ 99%]
.......................ss.ss............................................ [ 99%]
.....................s..................................s............... [ 99%]
...............................................sss..s..sss..ss.s........ [ 99%]
..........s...ss.....ss.......ss................ssss.s................s. [ 99%]
.........s.....sss...................................................... [ 99%]
........................................................................ [ 99%]
............................................s......................ss... [ 99%]
.........................s.s........s.......s..                          [100%]
=================================== FAILURES ===================================
_____________ TestDistributions.test_funcs[cdf-methods11-x-Normal] _____________
[gw0] linux -- Python 3.11.13 /nix/store/blmbwskhrdv9y3vibxbwhw7602aikfww-python3-3.11.13/bin/python3.11

self = <scipy.stats.tests.test_continuous.TestDistributions object at 0x7fffc0bc5450>
family = <class 'scipy.stats._new_distributions.Normal'>, func = 'cdf'
methods = {'complement', 'log/exp', 'quadrature'}, arg = 'x'

    @pytest.mark.fail_slow(10)
>   @pytest.mark.parametrize('family', families)

lib/python3.11/site-packages/scipy/stats/tests/test_continuous.py:227: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
lib/python3.11/site-packages/scipy/stats/tests/test_continuous.py:275: in test_funcs
    check_cdf2(dist, False, x, y, xy_result_shape, methods)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

dist = Normal(mu=np.float64(-0.9187317964644268), sigma=np.float64(0.7176673362763597))
log = False, x = array([-0.49592179, -0.1536084 ])
y = array([-0.88491264,         inf]), result_shape = (2,)
methods = {'log/exp', 'quadrature', 'subtraction'}

    def check_cdf2(dist, log, x, y, result_shape, methods):
        # Specialized test for 2-arg cdf since the interface is a bit different
        # from the other methods. Here, we'll use 1-arg cdf as a reference, and
        # since we have already checked 1-arg cdf in `check_nans_and_edges`, this
        # checks the equivalent of both `check_dist_func` and
        # `check_nans_and_edges`.
        methods = methods.copy()
    
        if log:
            if dist._overrides('_logcdf2_formula'):
                methods.add('formula')
            if dist._overrides('_logcdf_formula') or dist._overrides('_logccdf_formula'):
                methods.add('subtraction')
            if (dist._overrides('_cdf_formula')
                    or dist._overrides('_ccdf_formula')):
                methods.add('log/exp')
        else:
            if dist._overrides('_cdf2_formula'):
                methods.add('formula')
            if dist._overrides('_cdf_formula') or dist._overrides('_ccdf_formula'):
                methods.add('subtraction')
            if (dist._overrides('_logcdf_formula')
                    or dist._overrides('_logccdf_formula')):
                methods.add('log/exp')
    
        ref = dist.cdf(y) - dist.cdf(x)
        np.testing.assert_equal(ref.shape, result_shape)
    
        if result_shape == tuple():
            assert np.isscalar(ref)
    
        for method in methods:
            if isinstance(dist, DiscreteDistribution):
                message = ("Two argument cdf functions are currently only supported for "
                           "continuous distributions.")
                with pytest.raises(NotImplementedError, match=message):
                    res = (np.exp(dist.logcdf(x, y, method=method)) if log
                           else dist.cdf(x, y, method=method))
                continue
            res = (np.exp(dist.logcdf(x, y, method=method)) if log
                   else dist.cdf(x, y, method=method))
>           np.testing.assert_allclose(res, ref, atol=1e-14)
E           AssertionError: 
E           Not equal to tolerance rtol=1e-07, atol=1e-14
E           
E           Mismatched elements: 1 / 2 (50%)
E           Max absolute difference among violations: 3.42244257e-06
E           Max relative difference among violations: 2.3902497e-05
E            ACTUAL: array([-0.203325,  0.143187])
E            DESIRED: array([-0.203325,  0.143183])
E           Falsifying example: test_funcs(
E               self=<scipy.stats.tests.test_continuous.TestDistributions object at 0x7fffc0bc5450>,
E               family=scipy.stats._new_distributions.Normal,
E               func='cdf',
E               methods={'complement', 'log/exp', 'quadrature'},
E               arg='x',
E               data=data(...),
E               seed=11720,
E           )
E           Draw 1: 0
E           Draw 2: BroadcastableShapes(input_shapes=((), ()), result_shape=())
E           Draw 3: (2,)
E           Draw 4: (2,)
E           Explanation:
E               These lines were always and only run by failing examples:
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1009
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1010
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1015
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1016
E                   /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1021
E                   (and 11 more with settings.verbosity >= verbose)
E           
E           You can reproduce this example by temporarily adding @reproduce_failure('6.131.17', b'AXicc9I94cgAgmDE5MjICOFAaQBQRAQJ') as a decorator on your test case

lib/python3.11/site-packages/scipy/stats/tests/test_continuous.py:536: AssertionError
=============================== warnings summary ===============================
lib/python3.11/site-packages/scipy/conftest.py:265
lib/python3.11/site-packages/scipy/conftest.py:265
lib/python3.11/site-packages/scipy/conftest.py:265
lib/python3.11/site-packages/scipy/conftest.py:265
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/conftest.py:265: PytestUnknownMarkWarning: Unknown pytest.mark.array_api_backends - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    pytest.param(v, id=k, marks=pytest.mark.array_api_backends)

lib/python3.11/site-packages/scipy/spatial/tests/test_distance.py: 15 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/spatial/distance.py:3134: DeprecationWarning: The kulczynski1 metric is deprecated since SciPy 1.15.0 and will be removed in SciPy 1.17.0.  Replace usage of 'kulczynski1(u, v)' with '1/jaccard(u, v) - 1'.
    return cdist_fn(XA, XB, out=out, **kwargs)

lib/python3.11/site-packages/scipy/spatial/tests/test_distance.py: 800 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/spatial/distance.py:2789: DeprecationWarning: The kulczynski1 metric is deprecated since SciPy 1.15.0 and will be removed in SciPy 1.17.0.  Replace usage of 'kulczynski1(u, v)' with '1/jaccard(u, v) - 1'.
    dm[i, j] = metric(XA[i], XB[j], **kwargs)

lib/python3.11/site-packages/scipy/spatial/tests/test_distance.py: 15 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/spatial/distance.py:2338: DeprecationWarning: The kulczynski1 metric is deprecated since SciPy 1.15.0 and will be removed in SciPy 1.17.0.  Replace usage of 'kulczynski1(u, v)' with '1/jaccard(u, v) - 1'.
    return pdist_fn(X, out=out, **kwargs)

lib/python3.11/site-packages/scipy/spatial/tests/test_distance.py: 380 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/spatial/distance.py:2778: DeprecationWarning: The kulczynski1 metric is deprecated since SciPy 1.15.0 and will be removed in SciPy 1.17.0.  Replace usage of 'kulczynski1(u, v)' with '1/jaccard(u, v) - 1'.
    dm[k] = metric(X[i], X[j], **kwargs)

lib/python3.11/site-packages/scipy/spatial/tests/test_distance.py: 15 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/spatial/distance.py:3134: DeprecationWarning: The sokalmichener metric is deprecated since SciPy 1.15.0 and will be removed in SciPy 1.17.0.  Replace usage of 'sokalmichener(u, v)' with 'rogerstanimoto(u, v)'.
    return cdist_fn(XA, XB, out=out, **kwargs)

lib/python3.11/site-packages/scipy/spatial/tests/test_distance.py: 800 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/spatial/distance.py:2789: DeprecationWarning: The sokalmichener metric is deprecated since SciPy 1.15.0 and will be removed in SciPy 1.17.0.  Replace usage of 'sokalmichener(u, v)' with 'rogerstanimoto(u, v)'.
    dm[i, j] = metric(XA[i], XB[j], **kwargs)

lib/python3.11/site-packages/scipy/spatial/tests/test_distance.py: 15 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/spatial/distance.py:2338: DeprecationWarning: The sokalmichener metric is deprecated since SciPy 1.15.0 and will be removed in SciPy 1.17.0.  Replace usage of 'sokalmichener(u, v)' with 'rogerstanimoto(u, v)'.
    return pdist_fn(X, out=out, **kwargs)

lib/python3.11/site-packages/scipy/spatial/tests/test_distance.py: 380 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/spatial/distance.py:2778: DeprecationWarning: The sokalmichener metric is deprecated since SciPy 1.15.0 and will be removed in SciPy 1.17.0.  Replace usage of 'sokalmichener(u, v)' with 'rogerstanimoto(u, v)'.
    dm[k] = metric(X[i], X[j], **kwargs)

lib/python3.11/site-packages/scipy/stats/tests/test_axis_nan_policy.py: 79 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/stats/_stats_py.py:10917: SmallSampleWarning: One or more sample arguments is too small; all returned values will be NaN. See documentation for sample size requirements.
    return gmean(x, weights=weights, axis=axis, keepdims=keepdims)

lib/python3.11/site-packages/scipy/stats/tests/test_axis_nan_policy.py: 99 warnings
  /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/fromnumeric.py:3860: RuntimeWarning: Mean of empty slice.
    return _methods._mean(a, axis=axis, dtype=dtype,

lib/python3.11/site-packages/scipy/stats/tests/test_axis_nan_policy.py: 24 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/stats/_axis_nan_policy.py:423: SmallSampleWarning: `skewtest` requires at least 8 valid observations;slices with fewer observations will produce NaNs.
    return hypotest_fun_in(*args, **kwds)

lib/python3.11/site-packages/scipy/stats/tests/test_axis_nan_policy.py: 24 warnings
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/stats/_axis_nan_policy.py:423: SmallSampleWarning: `kurtosistest` requires at least 5 valid observations; slices with fewer observations will produce NaNs.
    return hypotest_fun_in(*args, **kwds)

lib/python3.11/site-packages/scipy/stats/tests/test_qmc.py::TestUtils::test_geometric_discrepancy_mst_with_zero_distances
  /nix/store/jgypiqjgz8radq92q9zdikpcc5sbn3id-python3.11-scipy-1.16.0/lib/python3.11/site-packages/scipy/stats/tests/test_qmc.py:235: UserWarning: Sample contains duplicate points.
    assert_allclose(qmc.geometric_discrepancy(sample, method='mst'), 0.5)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lib/python3.11/site-packages/scipy/stats/tests/test_continuous.py::TestDistributions::test_funcs[cdf-methods11-x-Normal] - AssertionError: 
Not equal to tolerance rtol=1e-07, atol=1e-14

Mismatched elements: 1 / 2 (50%)
Max absolute difference among violations: 3.42244257e-06
Max relative difference among violations: 2.3902497e-05
 ACTUAL: array([-0.203325,  0.143187])
 DESIRED: array([-0.203325,  0.143183])
Falsifying example: test_funcs(
    self=<scipy.stats.tests.test_continuous.TestDistributions object at 0x7fffc0bc5450>,
    family=scipy.stats._new_distributions.Normal,
    func='cdf',
    methods={'complement', 'log/exp', 'quadrature'},
    arg='x',
    data=data(...),
    seed=11720,
)
Draw 1: 0
Draw 2: BroadcastableShapes(input_shapes=((), ()), result_shape=())
Draw 3: (2,)
Draw 4: (2,)
Explanation:
    These lines were always and only run by failing examples:
        /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1009
        /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1010
        /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1015
        /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1016
        /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1021
        (and 11 more with settings.verbosity >= verbose)

You can reproduce this example by temporarily adding @reproduce_failure('6.131.17', b'AXicc9I94cgAgmDE5MjICOFAaQBQRAQJ') as a decorator on your test case
= 1 failed, 78499 passed, 5180 skipped, 305 xfailed, 15 xpassed, 2651 warnings in 500.44s (0:08:20) =
error: builder for '/nix/store/4kjdbygkjnrkygv5gyd4g7s0s23qwwca-python3.11-scipy-1.16.0.drv' failed with exit code 1;
       last 25 log lines:
       >  DESIRED: array([-0.203325,  0.143183])
       > Falsifying example: test_funcs(
       >     self=<scipy.stats.tests.test_continuous.TestDistributions object at 0x7fffc0bc5450>,
       >     family=scipy.stats._new_distributions.Normal,
       >     func='cdf',
       >     methods={'complement', 'log/exp', 'quadrature'},
       >     arg='x',
       >     data=data(...),
       >     seed=11720,
       > )
       > Draw 1: 0
       > Draw 2: BroadcastableShapes(input_shapes=((), ()), result_shape=())
       > Draw 3: (2,)
       > Draw 4: (2,)
       > Explanation:
       >     These lines were always and only run by failing examples:
       >         /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1009
       >         /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1010
       >         /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1015
       >         /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1016
       >         /nix/store/lfaj5ymm258wxj4gd1mp1k2vbx2ffadb-python3.11-numpy-2.3.1/lib/python3.11/site-packages/numpy/_core/arrayprint.py:1021
       >         (and 11 more with settings.verbosity >= verbose)
       >
       > You can reproduce this example by temporarily adding @reproduce_failure('6.131.17', b'AXicc9I94cgAgmDE5MjICOFAaQBQRAQJ') as a decorator on your test case
       > = 1 failed, 78499 passed, 5180 skipped, 305 xfailed, 15 xpassed, 2651 warnings in 500.44s (0:08:20) =
       For full logs, run:
         nix log /nix/store/4kjdbygkjnrkygv5gyd4g7s0s23qwwca-python3.11-scipy-1.16.0.drv
error: 1 dependencies of derivation '/nix/store/kyh0bjs67hjx7mc59k50dwr40gbdsp00-gnuradio-3.10.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/55l425qxa04lxi4mdqj33imh4q536flx-gnuradio-wrapped-3.10.12.0.drv' failed to build
```
### Additional context

The issue is due to Python 3.11 `scipy`. Gnuradio must use Python 3.13 scipy instead of Python 3.11.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.37, NixOS, 25.11 (Xantusia), 25.11pre830073.62e0f05ede1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/m305283ray2vnd2n01q228lb718kykh2-nixos/nixos`

### Notify maintainers

@doronbehar @bjornfor @fpletz @jiegec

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
GitHub: https://github.com/NixOS/nixpkgs/issues/425465
