From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: 0.8.40 -> 0.8.41
Date: Fri, 16 Aug 2024 04:06:11 +0000
Message-ID: <333199.c2292722665@nixpkgs.nixlore.dev>
In-Reply-To: <333199@nixpkgs.nixlore.dev>
References: <333199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333199#issuecomment-2292722665
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 333199` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mackup
- mackup.dist

Error:
```
mackup> ============================= test session starts ==============================
mackup> platform darwin -- Python 3.12.4, pytest-8.3.2, pluggy-1.5.0
mackup> rootdir: /private/tmp/nix-build-mackup-0.8.41.drv-0/source
mackup> configfile: pyproject.toml
mackup> collected 30 items
mackup> tests/test_config.py .............                                       [ 43%]
mackup> tests/test_main.py ..                                                    [ 50%]
mackup> tests/test_utils.py .............F.                                      [100%]
mackup> =================================== FAILURES ===================================
mackup> ______________________ TestMackup.test_is_process_running ______________________
mackup> self = <test_utils.TestMackup testMethod=test_is_process_running>
mackup>     def test_is_process_running(self):
mackup>         # A pgrep that has one letter and a wildcard will always return id 1
mackup> >       assert utils.is_process_running("a*")
mackup> E       AssertionError: assert False
mackup> E        +  where False = <function is_process_running at 0x106c3c720>('a*')
mackup> E        +    where <function is_process_running at 0x106c3c720> = utils.is_process_running
mackup> tests/test_utils.py:302: AssertionError
mackup> =========================== short test summary info ============================
mackup> FAILED tests/test_utils.py::TestMackup::test_is_process_running - AssertionError: assert False
mackup> ========================= 1 failed, 29 passed in 1.09s =========================
error: builder for '/nix/store/mfwdq4jfqfqbybq1mz0shi08ac19prdq-mackup-0.8.41.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ha2brnjzciyqabqh3x6jdavkhp2wnw7p-review-shell.drv' failed to build
```
