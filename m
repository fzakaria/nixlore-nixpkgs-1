From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdm
Date: Wed, 22 Nov 2023 09:22:20 +0000
Message-ID: <268683.c1822391659@nixpkgs.nixlore.dev>
In-Reply-To: <268683@nixpkgs.nixlore.dev>
References: <268683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268683#issuecomment-1822391659
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `nix-channel --update` I still can't build the package.
```
❯ nix repl
Welcome to Nix 2.18.1. Type :? for help.

nix-repl> :l <nixpkgs>
Added 19390 variables.

nix-repl> :b pdm
error: builder for '/nix/store/3aqyx84zrrbaxg73vsqqb81b839lcgcm-pdm-2.9.3.drv' failed with exit code 1;
       last 10 log lines:
       >     exec(code, locals())
       >   File "<string>", line 3, in <module>
       > ModuleNotFoundError: No module named 'first'
       > =========================== short test summary info ============================
       > XFAIL tests/models/test_candidates.py::test_parse_abnormal_specifiers - packaging 22 no longer supports legacy specifiers
       > FAILED tests/cli/test_build.py::test_build_with_no_isolation[False] - AssertionError: assert 1 == 0
       >  +  where 1 = RunResult(exit_code=1, stdout='Building sdist...\n', stderr='See /private/tmp/nix-build-pdm-2.9.3.drv-0/pdm-build-670g... <module>\nModuleNotFoundError: No module named \'first\'\nAdd \'-v\' to see the detailed traceback\n', exception=None).exit_code
       >  +  and   0 = int(False)
       > ================== 1 failed, 681 passed, 1 xfailed in 43.20s ===================
       > /nix/store/zv9jfmqy3lwknq5y3mxhp99r9n50ykjl-stdenv-darwin/setup: line 1605: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/3aqyx84zrrbaxg73vsqqb81b839lcgcm-pdm-2.9.3.drv'.
```
