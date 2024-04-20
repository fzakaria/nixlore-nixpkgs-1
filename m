From: "cterence" <cterence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3.11-mechanize (calibre dependency)
Date: Sat, 20 Apr 2024 15:56:49 +0000
Message-ID: <305577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305577
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build [calibre](https://mynixos.com/nixpkgs/package/calibre)

### Build log
```
error: builder for '/nix/store/m8jac0sxy76shl6iz4dy13q2bfjg3h4g-python3.11-mechanize-0.4.9.drv' failed with exit code 1;
       last 10 log lines:
       >
       > test/test_urllib2.py::test_response
       >   /nix/store/89hrs5x213f2h077mdfcqa2is08wfff6-python3.11-pytest-8.1.1/lib/python3.11/site-packages/_pytest/python.py:199: PytestReturnNotNoneWarning: Expected None, but test/test_urllib2.py::test_response returned <response_seek_wrapper at 0x7ffff5de9310 whose wrapped object = <closeable_response at 0x7ffff5de9010 whose fp = <_io.BytesIO object at 0x7ffff5ad5440>>>, which will be an error in a future version of pytest.  Did you mean to use `assert` instead of `return`?
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED test/test_urllib2.py::HandlerTests::test_ftp - AssertionError: 'image/gif' != None
       > =========== 1 failed, 249 passed, 3 deselected, 6 warnings in 1.90s ============
       > /nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/m8jac0sxy76shl6iz4dy13q2bfjg3h4g-python3.11-mechanize-0.4.9.drv'.
error: 1 dependencies of derivation '/nix/store/d647qy0idjbk92q6daj4khy2a0asjks7-calibre-7.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dlxqbi87a5mc531ay5samzcj31293k1w-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ibfb4qlsnndjakkibsq5ykjair850nsq-nixos-system-t14s-24.05.20240419.5c24cf2.drv' failed to build
```
### Additional context

python3.11-mechanize is a dependency of calibre.
Looks like the tests for the library are failing for the same assertion error : https://github.com/python-mechanize/mechanize/runs/23956922585 (detailed logs [here](https://dev.azure.com/divok/mechanize/_build/results?buildId=279&view=logs&jobId=e0559558-a9e0-59ed-a1f1-6f35696a7b48&j=e0559558-a9e0-59ed-a1f1-6f35696a7b48&t=df474825-f6bd-5645-ff6f-91070ede1e55)).

### Notify maintainers

@pSub (calibre)
@ryantm
@fabaff

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 24.05 (Uakari), 24.05.20240412.cfd6b5f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/yy5l09gfsagkv8rswblknmsjc2gyr20d-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305577
