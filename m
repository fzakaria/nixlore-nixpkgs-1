From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pybind11: 2.11.1 -> 2.12.0
Date: Mon, 01 Apr 2024 09:12:51 +0000
Message-ID: <299864.c2029455234@nixpkgs.nixlore.dev>
In-Reply-To: <299864@nixpkgs.nixlore.dev>
References: <299864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299864#issuecomment-2029455234
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I see a failing test in scipy in CI:
```
=================================== FAILURES ===================================
___ test_milp_timeout_16545[options0-Time limit reached. (HiGHS Status 13:] ____
[gw34] linux -- Python 3.11.8 /nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11
options = {'time_limit': 0.1}, msg = 'Time limit reached. (HiGHS Status 13:'
    @pytest.mark.skipif(np.intp(0).itemsize < 8,
                        reason="Unhandled 32-bit GCC FP bug")
    @pytest.mark.slow
    @pytest.mark.parametrize(["options", "msg"], [({"time_limit": 0.1}, _msg_time),
                                                  ({"node_limit": 1}, _msg_iter)])
    def test_milp_timeout_16545(options, msg):
        # Ensure solution is not thrown away if MILP solver times out
        # -- see gh-16545
        rng = np.random.default_rng(5123833489170494244)
        A = rng.integers(0, 5, size=(100, 100))
        b_lb = np.full(100, fill_value=-np.inf)
        b_ub = np.full(100, fill_value=25)
        constraints = LinearConstraint(A, b_lb, b_ub)
        variable_lb = np.zeros(100)
        variable_ub = np.ones(100)
        variable_bounds = Bounds(variable_lb, variable_ub)
        integrality = np.ones(100)
        c_vector = -np.ones(100)
        res = milp(
            c_vector,
            integrality=integrality,
            bounds=variable_bounds,
            constraints=constraints,
            options=options,
        )
    
        assert res.message.startswith(msg)
>       assert res["x"] is not None
E       assert None is not None
lib/python3.11/site-packages/scipy/optimize/tests/test_milp.py:323: AssertionError
=============================== warnings summary ===============================
lib/python3.11/site-packages/scipy/conftest.py:9: 64 warnings
  /nix/store/m067dwmf2yslbz013vhyfn1c8yj4z1gq-python3.11-scipy-1.12.0/lib/python3.11/site-packages/scipy/conftest.py:9: UserWarning: The numpy.array_api submodule is still experimental. See NEP 47.
    import numpy.array_api
lib/python3.11/site-packages/scipy/stats/tests/test_qmc.py::TestUtils::test_geometric_discrepancy_mst_with_zero_distances
  /nix/store/m067dwmf2yslbz013vhyfn1c8yj4z1gq-python3.11-scipy-1.12.0/lib/python3.11/site-packages/scipy/stats/tests/test_qmc.py:232: UserWarning: Sample contains duplicate points.
    assert_allclose(qmc.geometric_discrepancy(sample, method='mst'), 0.5)
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED lib/python3.11/site-packages/scipy/optimize/tests/test_milp.py::test_milp_timeout_16545[options0-Time limit reached. (HiGHS Status 13:] - assert None is not None
= 1 failed, 58921 passed, 2699 skipped, 237 xfailed, 16 xpassed, 65 warnings in 541.07s (0:09:01) =
```
I wonder if that is related to the pybind update. Maybe this should be reported upstream? Or perhaps it is a sort of timeout failure that will not exist on Hydra?
