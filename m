From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312packages.bsddb3
Date: Wed, 01 May 2024 10:20:46 +0000
Message-ID: <308232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308232
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build bsddb3 Python312packages

### Build log
```
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
Traceback (most recent call last):
  File "/build/bsddb3-6.2.9/test.py", line 42, in <module>
    import test3 as test
  File "/build/bsddb3-6.2.9/test3.py", line 138, in <module>
    from distutils.util import get_platform
ModuleNotFoundError: No module named 'distutils'
error: builder for '/nix/store/lwi0kygzgr0azj1hahcl57hzry3i5cw2-python3.12-bsddb3-6.2.9.drv' failed with exit code 1;
       last 10 log lines:
       > patching script interpreter paths in /nix/store/fidk6hgvsza9gl562y3vcpv2zrvcxhfs-python3.12-bsddb3-6.2.9-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > Traceback (most recent call last):
       >   File "/build/bsddb3-6.2.9/test.py", line 42, in <module>
       >     import test3 as test
       >   File "/build/bsddb3-6.2.9/test3.py", line 138, in <module>
       >     from distutils.util import get_platform
       > ModuleNotFoundError: No module named 'distutils'
       For full logs, run 'nix log /nix/store/lwi0kygzgr0azj1hahcl57hzry3i5cw2-python3.12-bsddb3-6.2.9.drv'.
```
### Additional context

Python 3.12 seems to have removed distutils package but it should be inside setuptools module according https://github.com/NixOS/nixpkgs/issues/253751

Sadly this package is a dependency of several Python packages.

### Notify maintainers

@jonringer @tjni @mweinelt

PS: the package has not maintainers.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05pre615148.6143fc5eeb9c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - nixpkgs: `/home/athena/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308232
