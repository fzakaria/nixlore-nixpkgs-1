From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pylint: 3.0.3 -> 3.1.0
Date: Fri, 05 Apr 2024 11:00:34 +0000
Message-ID: <293087.c2039510338@nixpkgs.nixlore.dev>
In-Reply-To: <293087@nixpkgs.nixlore.dev>
References: <293087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293087#issuecomment-2039510338
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade broke the build on aarch64-darwin: https://hydra.nixos.org/build/253881018
```
=================================== FAILURES ===================================
______________________ test_package[file_names1-<lambda>] ______________________
[gw0] darwin -- Python 3.11.8 /nix/store/c05vbvkjxarxkws9zkwrcwrzlsx9nd68-python3-3.11.8/bin/python3.11

finalize_linter = Checker 'main' (responsible for 'F0001', 'F0002', 'F0010', 'F0011', 'I0001', 'I0010', 'I0011', 'I0013', 'I0020', 'I0021', 'I0022', 'E0001', 'E0011', 'W0012', 'R0022', 'E0013', 'E0014', 'E0015')
file_names = ['precedence_test']
check = <function Equals.<locals>.<lambda> at 0x106c54360>

    @pytest.mark.parametrize(
        "file_names, check",
        [
            (["package.__init__"], Equals("")),
            (["precedence_test"], Equals("")),
            (["import_package_subpackage_module"], Equals("")),
            (["pylint.checkers.__init__"], lambda x: "__path__" not in x),
            ([join(REGR_DATA, "classdoc_usage.py")], Equals("")),
            ([join(REGR_DATA, "module_global.py")], Equals("")),
            ([join(REGR_DATA, "decimal_inference.py")], Equals("")),
            ([join(REGR_DATA, "absimp", "string.py")], Equals("")),
            ([join(REGR_DATA, "bad_package")], lambda x: "Unused import missing" in x),
        ],
    )
    def test_package(
        finalize_linter: PyLinter, file_names: list[str], check: Callable[[str], bool]
    ) -> None:
        finalize_linter.check(file_names)
        finalize_linter.reporter = cast(  # Due to fixture
            testutils.GenericTestReporter, finalize_linter.reporter
        )
        got = finalize_linter.reporter.finalize().strip()
>       assert check(got)
E       assert False
E        +  where False = <function Equals.<locals>.<lambda> at 0x106c54360>("E: 21: Module 'package.AudioTime' has no 'DECIMAL' member")

tests/test_regr.py:77: AssertionError
=========================== short test summary info ============================
FAILED tests/test_regr.py::test_package[file_names1-<lambda>] - assert False
============ 1 failed, 954 passed, 251 skipped, 5 xfailed in 23.70s ============
```
