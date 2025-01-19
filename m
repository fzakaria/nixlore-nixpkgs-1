From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: remove Z3 version hardcoding
Date: Sun, 19 Jan 2025 01:15:21 +0000
Message-ID: <374928.c2600377121@nixpkgs.nixlore.dev>
In-Reply-To: <374928@nixpkgs.nixlore.dev>
References: <374928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374928#issuecomment-2600377121
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stuck on this after trying to enable the tests to make sure the newer Z3 doesn't break anything:
```
solc> Testing Python scripts...(B
solc> ..........................................................................E....
solc> ======================================================================
solc> ERROR: test_gas_diff_stats (unittest.loader._FailedTest.test_gas_diff_stats)
solc> ----------------------------------------------------------------------
solc> ImportError: Failed to import test module: test_gas_diff_stats
solc> Traceback (most recent call last):
solc>   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/unittest/loader.py", line 396, in _find_test_path
solc>     module = self._get_module_from_name(name)
solc>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
solc>   File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/unittest/loader.py", line 339, in _get_module_from_name
solc>     __import__(name)
solc>   File "/build/source/test/scripts/test_gas_diff_stats.py", line 8, in <module>
solc>     from gas_diff_stats import collect_statistics
solc>   File "/build/source/scripts/../scripts/gas_diff_stats.py", line 20, in <module>
solc>     from parsec import generate, ParseError, regex, string, optional
solc> ModuleNotFoundError: No module named 'parsec'
solc> ----------------------------------------------------------------------
solc> Ran 79 tests in 0.015s
solc> FAILED (errors=1)
```
