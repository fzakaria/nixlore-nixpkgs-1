From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.psycopg
Date: Sun, 03 Dec 2023 21:07:29 +0000
Message-ID: <271926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271926
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build github:nixos/nixpkgs/0c6d8c783336a59f4c59d4a6daed6ab269c4b361#python3Packages.psycopg`

### Build log

Two problems occur in the build, firstly during `pytest`:
```
       > >       assert n[0] == n[1] == n[2], f"objects leaked: {n[1] - n[0]}, {n[2] - n[1]}"
       > E       AssertionError: objects leaked: 0, -2
       > E       assert 178237 == 178235
       >
       > tests/test_cursor_async.py:803: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-one-1-t] - AssertionError: objects leaked: 2, 0
       > FAILED tests/test_cursor_async.py::test_leak[asyncio-namedtuple_row-many-0-s] - AssertionError: objects leaked: 0, -2
       > FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-one-0-b] - AssertionError: objects leaked: 2, 0
       > FAILED tests/test_cursor_async.py::test_leak[asyncio-tuple_row-all-1-s] - AssertionError: objects leaked: 2, 0
       > FAILED tests/test_cursor_async.py::test_leak[asyncio-dict_row-all-0-t] - AssertionError: objects leaked: 0, -2
       > = 5 failed, 4464 passed, 148 skipped, 78 deselected, 29 xfailed in 260.35s (0:04:20) =
       > /nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux/setup: line 1559: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/g3nb1a6619sjx3b17c03w18kfcss0pkz-python3.11-psycopg-3.1.13.drv'.

```
Then during `pythonImportsCheckPhase`:
```
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: psycopg psycopg_c psycopg_pool
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >   File "<string>", line 1, in <lambda>
       >   File "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/importlib/__init__.py", line 126, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'psycopg_pool'
       For full logs, run 'nix log /nix/store/0swnb2x3504y4s2yvmasxg8074ny518p-python3.11-psycopg-3.1.13.drv'.
error: 1 dependencies of derivation '/nix/store/dpzbh9iamx2sx1lw29wrkyfnd9a1w5mp-python3-3.11.6-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r71zzj8h4z11ax5isjyr73ydxcvpgjkb-nix-shell-env.drv' failed to build

```
### Additional context

 I am in the process of creating a pull request that deals with both of the above problems and also updates the package to version `3.1.14` as that was available. Import issue fix is simple, add the imported packages to `propagatedBuildInputs`. The `pytest` fails demonstrate flaky behaviour so disabling tests is the only option to consistently fix the issues as far as I understand (<https://github.com/psycopg/psycopg/issues/692>).

### Notify maintainers

@mweinelt

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.11 (Tapir), 23.11.20231024.8efd5d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/store/z1nvpjx9vd4151vx2krxzmx2p1a36pf9-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271926
