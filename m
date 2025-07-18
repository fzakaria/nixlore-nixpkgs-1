From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdcm: 3.0.25 -> 3.0.26
Date: Fri, 18 Jul 2025 01:12:53 +0000
Message-ID: <422597.c3086219738@nixpkgs.nixlore.dev>
In-Reply-To: <422597@nixpkgs.nixlore.dev>
References: <422597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422597#issuecomment-3086219738
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dependency failure of python3Packages.formulaic
```
error: builder for '/nix/store/i490wc3gv769hcm57ykgpx92mnyg09fp-python3.13-formulaic-1.1.1.drv' failed with exit code 1;
       last 25 log lines:
       >
       >     @pytest.mark.parametrize("formula,tests", PANDAS_TESTS.items())
       >     @pytest.mark.parametrize("output", ["pandas", "numpy", "sparse"])
       >     def test_na_handling(self, data_with_nulls, formula, tests, output):
       >         mm = PandasMaterializer(data_with_nulls).get_model_matrix(
       >             formula, output=output
       >         )
       >         if output == "pandas":
       >             assert isinstance(mm, pandas.DataFrame)
       >             assert list(mm.columns) == tests[2]
       >         elif output == "numpy":
       >             assert isinstance(mm, numpy.ndarray)
       >
       >         else:
       > >           assert isinstance(mm, spsparse.csc_matrix)
       > E           AssertionError: assert False
       > E            +  where False = isinstance(<COOrdinate sparse matrix of dtype 'float64'\n  with 2 stored elements and shape (1, 2)>, <class 'scipy.sparse._csc.csc_matrix'>)
       > E            +    where <class 'scipy.sparse._csc.csc_matrix'> = spsparse.csc_matrix
       >
       > tests/materializers/test_pandas.py:215: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/materializers/test_pandas.py::TestPandasMaterializer::test_get_model_matrix_sparse[A:a-tests3] - AssertionError: assert False
       > FAILED tests/materializers/test_pandas.py::TestPandasMaterializer::test_get_model_matrix_sparse[A:B-tests4] - AssertionError: assert False
       > FAILED tests/materializers/test_pandas.py::TestPandasMaterializer::test_na_handling[sparse-A:a-tests3] - AssertionError: assert False
       > ================== 3 failed, 488 passed, 11 skipped in 4.90s ===================
       For full logs, run:
         nix log /nix/store/i490wc3gv769hcm57ykgpx92mnyg09fp-python3.13-formulaic-1.1.1.drv
```
