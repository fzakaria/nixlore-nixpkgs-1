From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-survival: 0.21.0 -> 0.22.1; fix build
Date: Tue, 07 Nov 2023 12:45:32 +0000
Message-ID: <266019.c1798431088@nixpkgs.nixlore.dev>
In-Reply-To: <266019@nixpkgs.nixlore.dev>
References: <266019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266019#issuecomment-1798431088
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a significant error.
We just need to add this test to disabledTests as a flaky one.
```
>           return func(*args, **kwds)
E           AssertionError: 
E           Arrays are not almost equal to 5 decimals
E           alphas[22] [0].a mismatch
E           Mismatched elements: 1 / 1 (100%)
E           Max absolute difference: 2.79955566e-05
E           Max relative difference: 1.03381292e-12
E            x: array(27079905.88052)
E            y: array(27079905.8805)
```
```
=================================== FAILURES ===================================
_ TestCoxnetBaselineModel.test_baseline_predict[predict_cumulative_hazard_function-False] _

self = <test_coxnet.TestCoxnetBaselineModel object at 0x168aed4e0>
breast_cancer = (     X200726_at  ...  size
0     10.926361  ...   3.0
1     12.242090  ...   3.0
2     11.661716  ...   2.5
3     12.... True,  404.), (False, 2225.),
       (False, 2722.), (False, 1781.)],
      dtype=[('e.tdm', '?'), ('t.tdm', '<f8')]))
fn = 'predict_cumulative_hazard_function', normalize_options = False

    @pytest.mark.parametrize("fn", ["predict_survival_function", "predict_cumulative_hazard_function"])
    def test_baseline_predict(self, breast_cancer, fn, normalize_options):
        X, y = breast_cancer
    
        coxnet_1, coxnet_2, X_test, X_test_t = self._fit(X, y, normalize_options)
    
        time_points = np.unique(y["t.tdm"])
    
        for k, (a_1, a_2) in enumerate(zip(coxnet_1.alphas_, coxnet_2.alphas_)):
            pred_1 = getattr(coxnet_1, fn)(X_test, alpha=a_1)
            pred_2 = getattr(coxnet_2, fn)(X_test_t, alpha=a_2)
    
            for i, (f1, f2) in enumerate(zip(pred_1, pred_2)):
>               assert_array_almost_equal(f1.a, f2.a, 5, err_msg=f"alphas[{k}] [{i}].a mismatch")

tests/test_coxnet.py:1327: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/ak3zf631ws2rwsl5qq0x3v7j18h0c2jj-python3-3.10.13/lib/python3.10/contextlib.py:79: in inner
    return func(*args, **kwds)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

args = (<function assert_array_almost_equal.<locals>.compare at 0x16996dd80>, 27079905.88052468, 27079905.880496684)
kwds = {'err_msg': 'alphas[22] [0].a mismatch', 'header': 'Arrays are not almost equal to 5 decimals', 'precision': 5, 'verbose': True}

    @wraps(func)
    def inner(*args, **kwds):
        with self._recreate_cm():
>           return func(*args, **kwds)
E           AssertionError: 
E           Arrays are not almost equal to 5 decimals
E           alphas[22] [0].a mismatch
E           Mismatched elements: 1 / 1 (100%)
E           Max absolute difference: 2.79955566e-05
E           Max relative difference: 1.03381292e-12
E            x: array(27079905.88052)
E            y: array(27079905.8805)

/nix/store/ak3zf631ws2rwsl5qq0x3v7j18h0c2jj-python3-3.10.13/lib/python3.10/contextlib.py:79: AssertionError
```
