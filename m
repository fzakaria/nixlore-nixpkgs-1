From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python3Packages.mariadb` fails to build
Date: Sun, 04 Aug 2024 06:57:44 +0000
Message-ID: <332175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332175
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`python3Packages.mariadb` fails to build.

### Steps To Reproduce
```shell
nix build github:nixos/nixpkgs/e348e455ebf4bdadf777e7c8c31f450785598e98#python3.pkgs.mariadb
```
### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
```
[42.1 MiB DL] evaluating derivation 'github:nixos/nixpkgs/e348e455ebf4bdadf777e7c8c31f450785598e98#pyth
error: builder for '/nix/store/08pfkp5ijzqj0whmz2gg86j1bzq4bgp8-python3.12-mariadb-1.1.4.drv' failed with exit code 1;
       last 25 log lines:
       > Finished executing pythonRemoveTestsDir
       > calling 'postFixup' function hook '_makeSymlinksRelativeInAllOutputs'
       > calling 'postFixup' function hook '_multioutPropagateDev'
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: mariadb
       > Traceback (most recent call last):
       >   File "<string>", line 1, in <module>
       >   File "<string>", line 1, in <lambda>
       >   File "/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/importlib/__init__.py", line 90, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 995, in exec_module
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "/nix/store/rvh62356jy8rghmfn1jcka645lx71f8n-python3.12-mariadb-1.1.4/lib/python3.12/site-packages/mariadb/__init__.py", line 29, in <module>
       >     from mariadb.connections import Connection
       >   File "/nix/store/rvh62356jy8rghmfn1jcka645lx71f8n-python3.12-mariadb-1.1.4/lib/python3.12/site-packages/mariadb/connections.py", line 25, in <module>
       >     from distutils.version import StrictVersion
       > ModuleNotFoundError: No module named 'distutils'
       For full logs, run 'nix log /nix/store/08pfkp5ijzqj0whmz2gg86j1bzq4bgp8-python3.12-mariadb-1.1.4.drv'.
```
### Additional context

Solved by #289256.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/xjn3184743q0fxayzwrhil2i06pr61x8-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.05 (Uakari), 24.05.20240701.d032c1a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - channels(pamplemousse): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/xjn3184743q0fxayzwrhil2i06pr61x8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332175
