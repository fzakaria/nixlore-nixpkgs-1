From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylddwrap: set `pyproject = true`, fix flaky build
Date: Sat, 19 Apr 2025 10:46:46 +0000
Message-ID: <400032.c2816654966@nixpkgs.nixlore.dev>
In-Reply-To: <400032@nixpkgs.nixlore.dev>
References: <400032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400032#issuecomment-2816654966
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-linux`
> ❌ 2 packages failed to build:
>
>     * python312Packages.pylddwrap
>
>     * python312Packages.pylddwrap.dist

Failed `deal-solver` build, not related to this PR:
```
error: builder for '/nix/store/frljbhw3kxgrzw2wbcraqni5pzzvvmqp-python3.12-deal-solver-0.1.2.drv' failed with exit code 1;
       last 25 log lines:
       > tests/test_type_errors.py::test_type_error__table[prefer_fp-4[:4]-'int' object is not subscriptable]
       > tests/test_type_errors.py::test_type_error__table[prefer_real-4[0]-'int' object is not subscriptable]
       > tests/test_type_errors.py::test_type_error__table[prefer_real-4[:4]-'int' object is not subscriptable]
       >   <string>:1: SyntaxWarning: 'int' object is not subscriptable; perhaps you missed a comma?
       >
       > tests/test_type_errors.py::test_type_error__table[prefer_fp-4.1[0]-'float' object is not subscriptable]
       > tests/test_type_errors.py::test_type_error__table[prefer_fp-4.1[:4]-'float' object is not subscriptable]
       > tests/test_type_errors.py::test_type_error__table[prefer_real-4.1[0]-'float' object is not subscriptable]
       > tests/test_type_errors.py::test_type_error__table[prefer_real-4.1[:4]-'float' object is not subscriptable]
       >   <string>:1: SyntaxWarning: 'float' object is not subscriptable; perhaps you missed a comma?
       >
       > tests/test_type_errors.py::test_type_error__table[prefer_fp-True[0]-'bool' object is not subscriptable]
       > tests/test_type_errors.py::test_type_error__table[prefer_fp-True[:4]-'bool' object is not subscriptable]
       > tests/test_type_errors.py::test_type_error__table[prefer_real-True[0]-'bool' object is not subscriptable]
       > tests/test_type_errors.py::test_type_error__table[prefer_real-True[:4]-'bool' object is not subscriptable]
       >   <string>:1: SyntaxWarning: 'bool' object is not subscriptable; perhaps you missed a comma?
       >
       > tests/test_types/test_bool.py::test_expr_asserts_ok[~True == -2]
       >   /build/source/tests/test_types/test_bool.py:51: DeprecationWarning: Bitwise inversion '~' on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the 'not' operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
       >     assert eval(check)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_types/test_set.py::test_expr_asserts_ok[len({4, 5, 5, 6}) >= 3] - AssertionError: assert <Conclusion.SKIP: 'skipped'> is <Conclusion.OK: 'pro...
       > ================= 1 failed, 6893 passed, 33 warnings in 12.64s =================
       For full logs, run:
         nix log /nix/store/frljbhw3kxgrzw2wbcraqni5pzzvvmqp-python3.12-deal-solver-0.1.2.drv
```
Edit: this seems to be a flaky test since I got an error in another build for x86_64-linux. I think I will disable it.
