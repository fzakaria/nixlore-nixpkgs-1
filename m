From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pot: 0.9.4 -> 0.9.5
Date: Fri, 29 Nov 2024 07:48:43 +0000
Message-ID: <357577.c2507257081@nixpkgs.nixlore.dev>
In-Reply-To: <357577@nixpkgs.nixlore.dev>
References: <357577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357577#issuecomment-2507257081
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

excerpt from `nix log /nix/store/qykams149mwri5kz2qbm8xnq3f78kq6i-python3.11-hyppo-0.5.1.drv `:
```
=================================== FAILURES ===================================
_________ TestFCIT.test_linear_oned[1000-7.733-5.378401185056561e-05] __________

self = <hyppo.conditional.tests.test_FCIT.TestFCIT object at 0x7ffde2c48ed0>
n = 1000, obs_stat = 7.733, obs_pvalue = 5.378401185056561e-05

    @pytest.mark.parametrize(
        "n, obs_stat, obs_pvalue",
        [
            (2000, 11.677197, 3.8168e-06),
            (1000, 7.733, 5.378401185056561e-05),
        ],
    )
    def test_linear_oned(self, n, obs_stat, obs_pvalue):
        np.random.seed(123456789)
        x, y = rot_ksamp("linear", n, 1, k=2)
        np.random.seed(123456789)
        stat, pvalue = FCIT().test(x, y)

        assert_almost_equal(stat, obs_stat, decimal=-1)
>       assert_almost_equal(pvalue, obs_pvalue, decimal=4)

hyppo/conditional/tests/test_FCIT.py:24:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

args = (0.00021334884746265645, 5.378401185056561e-05), kwds = {'decimal': 4}

    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
E           AssertionError:
E           Arrays are not almost equal to 4 decimals
E            ACTUAL: 0.00021334884746265645
E            DESIRED: 5.378401185056561e-05

/nix/store/igyzv5c2v672mhmx1ha1i7062y6rggqs-python3-3.11.10/lib/python3.11/contextlib.py:81: AssertionError
=============================== warnings summary ===============================
hyppo/independence/hhg.py:3
  /build/source/hyppo/independence/hhg.py:3: DeprecationWarning: Please import `random` from the `scipy.sparse` namespace; the `scipy.sparse.construct` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.sparse.construct import random

hyppo/kgof/kernel.py:93
  /build/source/hyppo/kgof/kernel.py:93: DeprecationWarning: invalid escape sequence '\s'
    """

hyppo/kgof/kernel.py:132
  /build/source/hyppo/kgof/kernel.py:132: DeprecationWarning: invalid escape sequence '\s'
    """

hyppo/kgof/kernel.py:234
  /build/source/hyppo/kgof/kernel.py:234: DeprecationWarning: invalid escape sequence '\s'
    """

hyppo/kgof/tests/test_density.py:4
  /build/source/hyppo/kgof/tests/test_density.py:4: DeprecationWarning: Please import `norm` from the `scipy.linalg` namespace; the `scipy.linalg.misc` namespace is deprecated and will be removed in SciPy 2.0.0.
    from scipy.linalg.misc import norm

hyppo/discrim/tests/test_discrim_one_samp.py::TestOneSample::test_same_one
hyppo/discrim/tests/test_discrim_one_samp.py::TestOneSample::test_diff_one
  /build/source/hyppo/tools/common.py:92: RuntimeWarning: The number of replications is low (under 1000), and p-value calculations may be unreliable. Use the p-value result, with caution!
    warnings.warn(msg, RuntimeWarning)

hyppo/independence/tests/test_kmerf.py::TestKMERFStat::test_oned[linear-0.26096478961164743-2.210668062138582e-07]
hyppo/independence/tests/test_kmerf.py::TestKMERFStat::test_oned[linear-0.26096478961164743-2.210668062138582e-07]
hyppo/independence/tests/test_kmerf.py::TestKMERFStat::test_oned[spiral-0.038750928574255245-0.031366764487060314]
hyppo/independence/tests/test_kmerf.py::TestKMERFStat::test_oned[spiral-0.038750928574255245-0.031366764487060314]
hyppo/independence/tests/test_kmerf.py::TestKMERFStat::test_oned[multimodal_independence-0.0-0.31731050786291115]
hyppo/independence/tests/test_kmerf.py::TestKMERFStat::test_oned[multimodal_independence-0.0-0.31731050786291115]
hyppo/ksample/tests/test_ksamp.py::TestKSample::test_rf
  /nix/store/yicgx1fa0pyfax9x7gdqi6p2pkq0y0jk-python3.11-scikit-learn-1.5.2/lib/python3.11/site-packages/sklearn/base.py:1473: DataConversionWarning: A column-vector y was passed when a 1d array was expected. Please change the shape of y to (n_samples,), for example using ravel().
    return fit_method(estimator, *args, **kwargs)

hyppo/kgof/tests/test_density.py::TestNormal::test_log_den[2-2]
  /nix/store/0z1hpjr0zia6j7jfvqnarl29xds1vyk2-python3.11-scipy-1.14.1/lib/python3.11/site-packages/scipy/stats/_multivariate.py:757: RuntimeWarning: covariance is not symmetric positive-semidefinite.
    out = random_state.multivariate_normal(mean, cov, size)

hyppo/ksample/tests/test_mean_embedding.py::TestMeanEmbedding::test_one_frequency[0.0164-0.898]
  /build/source/hyppo/ksample/mean_embedding.py:169: DeprecationWarning: Conversion of an array with ndim > 0 to a scalar is deprecated, and will error in future. Ensure you extract a single element from your array before performing this operation. (Deprecated NumPy 1.25.)
    stat = float(num_samples * mu**2) / float(sigma)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED hyppo/conditional/tests/test_FCIT.py::TestFCIT::test_linear_oned[1000-7.733-5.378401185056561e-05] - AssertionError:
====== 1 failed, 568 passed, 4 skipped, 16 warnings in 333.82s (0:05:33) =======
```
