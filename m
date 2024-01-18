From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipy: Disable tests on i686
Date: Thu, 18 Jan 2024 15:24:11 +0000
Message-ID: <277306.c1898690531@nixpkgs.nixlore.dev>
In-Reply-To: <277306@nixpkgs.nixlore.dev>
References: <277306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277306#issuecomment-1898690531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails again :/
```

=================================== FAILURES ===================================
_______ test_boost[<Data for elliprg: ellint_rg_xy0_ipp-ellint_rg_xy0>] ________
[gw0] linux -- Python 3.11.7 /nix/store/g2b4np3892nwnfj2dwmvywg19p8g0jp5-python3-3.11.7/bin/python3.11
lib/python3.11/site-packages/scipy/special/tests/test_data.py:565: in test_boost
    _test_factory(test)
        test       = <Data for elliprg: ellint_rg_xy0_ipp-ellint_rg_xy0>
lib/python3.11/site-packages/scipy/special/tests/test_data.py:613: in _test_factory
    test.check(dtype=dtype)
E   AssertionError: 
E   Max |adiff|: 5.32907e-15
E   Max |rdiff|: 5.16203e-16
E   Bad results (1 out of 252) for the following points (in output 0):
E                304.2257080078125               63.23591613769531                              0. =>             10.323591122289685 !=              10.32359112228969  (rdiff           5.16203175336414e-16)
        dtype      = <class 'numpy.float64'>
        sup        = <numpy.testing._private.utils.suppress_warnings object at 0xc470fa50>
        test       = <Data for elliprg: ellint_rg_xy0_ipp-ellint_rg_xy0>
_ TestLevyStable.test_distribution_outside_support[pdf--1.0-points3-0.0-0.75] __
[gw61] linux -- Python 3.11.7 /nix/store/g2b4np3892nwnfj2dwmvywg19p8g0jp5-python3-3.11.7/bin/python3.11
lib/python3.11/site-packages/scipy/stats/tests/test_distributions.py:5233: in test_distribution_outside_support
    assert_almost_equal(
        alpha      = 0.75
        beta       = -1.0
        expected   = 0.0
        function   = <bound method levy_stable_gen.pdf of <scipy.stats._levy_stable.levy_stable_gen object at 0xce486f70>>
        points     = array([ 0.        ,  2.77777778,  5.55555556,  8.33333333, 11.11111111,
       13.88888889, 16.66666667, 19.44444444, 22.22222222, 25.        ])
        self       = <scipy.stats.tests.test_distributions.TestLevyStable object at 0xc6e4f890>
../g2b4np3892nwnfj2dwmvywg19p8g0jp5-python3-3.11.7/lib/python3.11/contextlib.py:81: in inner
    return func(*args, **kwds)
        args       = (array([0.25246025, 0.        , 0.        , 0.        , 0.        ,
       0.        , 0.        , 0.        , 0.        , 0.        ]),
 array([0., 0., 0., 0., 0., 0., 0., 0., 0., 0.]))
        func       = <function assert_almost_equal at 0xe3584208>
        kwds       = {}
        self       = <contextlib._GeneratorContextManager object at 0xe35f6f90>
../g2b4np3892nwnfj2dwmvywg19p8g0jp5-python3-3.11.7/lib/python3.11/contextlib.py:81: in inner
    return func(*args, **kwds)
        args       = (array([0.25246025, 0.        , 0.        , 0.        , 0.        ,
       0.        , 0.        , 0.        , 0.        , 0.        ]),
 array([0., 0., 0., 0., 0., 0., 0., 0., 0., 0.]),
 7,
 '')
        func       = <function assert_array_almost_equal at 0xe3584438>
        kwds       = {}
        self       = <contextlib._GeneratorContextManager object at 0xe35f6f50>
../g2b4np3892nwnfj2dwmvywg19p8g0jp5-python3-3.11.7/lib/python3.11/contextlib.py:81: in inner
    return func(*args, **kwds)
E   AssertionError: 
E   Arrays are not almost equal to 7 decimals
E   
E   Mismatched elements: 1 / 10 (10%)
E   Max absolute difference: 0.25246025
E   Max relative difference: inf
E    x: array([0.2524602, 0.       , 0.       , 0.       , 0.       , 0.       ,
E          0.       , 0.       , 0.       , 0.       ])
E    y: array([0., 0., 0., 0., 0., 0., 0., 0., 0., 0.])
        args       = (<function assert_array_almost_equal.<locals>.compare at 0xd09f1a28>,
 array([0.25246025, 0.        , 0.        , 0.        , 0.        ,
       0.        , 0.        , 0.        , 0.        , 0.        ]),
 array([0., 0., 0., 0., 0., 0., 0., 0., 0., 0.]))
        func       = <function assert_array_compare at 0xe3584348>
        kwds       = {'err_msg': '',
 'header': 'Arrays are not almost equal to 7 decimals',
 'precision': 7,
 'verbose': True}
        self       = <contextlib._GeneratorContextManager object at 0xe35f6f70>
=========================== short test summary info ============================
FAILED lib/python3.11/site-packages/scipy/special/tests/test_data.py::test_boost[<Data for elliprg: ellint_rg_xy0_ipp-ellint_rg_xy0>] - AssertionError: 
FAILED lib/python3.11/site-packages/scipy/stats/tests/test_distributions.py::TestLevyStable::test_distribution_outside_support[pdf--1.0-points3-0.0-0.75] - AssertionError: 
= 2 failed, 39625 passed, 2253 skipped, 481 xfailed, 10 xpassed in 521.59s (0:08:41) =
error: builder for '/nix/store/xyigsd9bsx7zl0ds6njbl77313mia0hm-python3.11-scipy-1.11.4.drv' failed with exit code 1;
```
