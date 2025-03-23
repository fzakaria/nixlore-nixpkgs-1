From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql{,TestHook}: avoid running postgresql during builds on darwin
Date: Sun, 23 Mar 2025 17:45:30 +0000
Message-ID: <392430.c2746334995@nixpkgs.nixlore.dev>
In-Reply-To: <392430@nixpkgs.nixlore.dev>
References: <392430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392430#issuecomment-2746334995
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `python3Packages.asyncpg` fails after re-enabling the tests:

```
============================= test session starts ==============================
platform linux -- Python 3.12.9, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/asyncpg-0.30.0
configfile: pyproject.toml
testpaths: tests
plugins: xdist-3.6.1
80 workers [313 items]   m
s..ss...s.s..s.F...................................s.s.........................................................................................................>
=================================== FAILURES ===================================
____________________ TestConnectParams.test_connect_params _____________________
[gw38] linux -- Python 3.12.9 /nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/bin/python3.12
Traceback (most recent call last):
  File "/nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/lib/python3.12/unittest/case.py", line 58, in testPartExecutor
    yield
  File "/nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/lib/python3.12/unittest/case.py", line 634, in run
    self._callTestMethod(testMethod)
  File "/nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/lib/python3.12/unittest/case.py", line 589, in _callTestMethod
    if method() is not None:
       ^^^^^^^^
  File "/build/asyncpg-0.30.0/tests/test_connect.py", line 1237, in test_connect_params
    self.run_testcase(testcase)
  File "/build/asyncpg-0.30.0/tests/test_connect.py", line 1154, in run_testcase
    addrs, params = connect_utils._parse_connect_dsn_and_args(
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/n33chcqvmsygqhm87b1swidp9q26lgqf-python3.12-asyncpg-0.30.0/lib/python3.12/site-packages/asyncpg/connect_utils.py", line 280, in _parse_conne>
    parsed = urllib.parse.urlparse(dsn)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/lib/python3.12/urllib/parse.py", line 395, in urlparse
    splitresult = urlsplit(url, scheme, allow_fragments)
                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/lib/python3.12/urllib/parse.py", line 516, in urlsplit
    _check_bracketed_netloc(netloc)
  File "/nix/store/cxhrrsf7spcgdkrxmlbfzc1bh46rzf7w-python3-3.12.9/lib/python3.12/urllib/parse.py", line 451, in _check_bracketed_netloc
    raise ValueError("Invalid IPv6 URL")
ValueError: Invalid IPv6 URL
=========================== short test summary info ============================
FAILED tests/test_connect.py::TestConnectParams::test_connect_params - ValueError: Invalid IPv6 URL
================== 1 failed, 304 passed, 8 skipped in 22.72s ===================
```
