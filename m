From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.astroid: 3.0.1 -> 3.0.2
Date: Fri, 12 Jan 2024 18:04:16 +0000
Message-ID: <280519.c1889736632@nixpkgs.nixlore.dev>
In-Reply-To: <280519@nixpkgs.nixlore.dev>
References: <280519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280519#issuecomment-1889736632
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either way the commit falls short of the expectation, that it would explain the necessity of merging it.

For aarch64-linux on staging I still see the following test failure, even with this change:
```
________________ test_error_writing_charmap_file_is_suppressed _________________
[gw16] linux -- Python 3.11.7 /nix/store/1dv5m71dgl6n8dxd7riqjz094vqmyws8-python3-3.11.7/bin/python3.11
Traceback (most recent call last):
  File "/nix/store/nr4rvag88la7v3cwy1miff30xhzmsxai-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 341, in from_call
    result: Optional[TResult] = func()
                                ^^^^^^
  File "/nix/store/nr4rvag88la7v3cwy1miff30xhzmsxai-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 262, in <lambda>
    lambda: ihook(item=item, **kwds), when=when, reraise=reraise
            ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g0hgsm1rxx5d6x69mg7whdv7is6dai0s-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493, in __call__
    return self._hookexec(self.name, self._hookimpls, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g0hgsm1rxx5d6x69mg7whdv7is6dai0s-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115, in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g0hgsm1rxx5d6x69mg7whdv7is6dai0s-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 152, in _multicall
    return outcome.get_result()
           ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g0hgsm1rxx5d6x69mg7whdv7is6dai0s-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_result.py", line 114, in get_result
    raise exc.with_traceback(exc.__traceback__)
  File "/nix/store/g0hgsm1rxx5d6x69mg7whdv7is6dai0s-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77, in _multicall
    res = hook_impl.function(*args)
          ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nr4rvag88la7v3cwy1miff30xhzmsxai-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 177, in pytest_runtest_call
    raise e
  File "/nix/store/nr4rvag88la7v3cwy1miff30xhzmsxai-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/runner.py", line 169, in pytest_runtest_call
    item.runtest()
  File "/nix/store/nr4rvag88la7v3cwy1miff30xhzmsxai-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/python.py", line 1792, in runtest
    self.ihook.pytest_pyfunc_call(pyfuncitem=self)
  File "/nix/store/g0hgsm1rxx5d6x69mg7whdv7is6dai0s-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_hooks.py", line 493, in __call__
    return self._hookexec(self.name, self._hookimpls, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g0hgsm1rxx5d6x69mg7whdv7is6dai0s-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_manager.py", line 115, in _hookexec
    return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g0hgsm1rxx5d6x69mg7whdv7is6dai0s-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 113, in _multicall
    raise exception.with_traceback(exception.__traceback__)
  File "/nix/store/g0hgsm1rxx5d6x69mg7whdv7is6dai0s-python3.11-pluggy-1.3.0/lib/python3.11/site-packages/pluggy/_callers.py", line 77, in _multicall
    res = hook_impl.function(*args)
          ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/nr4rvag88la7v3cwy1miff30xhzmsxai-python3.11-pytest-7.4.3/lib/python3.11/site-packages/_pytest/python.py", line 194, in pytest_pyfunc_call
    result = testfunction(**testargs)
             ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/hypothesis-python/tests/cover/test_charmap.py", line 182, in test_error_writing_charmap_file_is_suppressed
    cm.charmap_file().unlink()
  File "/nix/store/1dv5m71dgl6n8dxd7riqjz094vqmyws8-python3-3.11.7/lib/python3.11/pathlib.py", line 1147, in unlink
    os.unlink(self)
FileNotFoundError: [Errno 2] No such file or directory: '/build/source/hypothesis-python/.hypothesis/unicode_data/14.0.0/charmap.json.gz'
