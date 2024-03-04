From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.imread (missing 1 required positional argument: 'filename')
Date: Mon, 04 Mar 2024 08:38:03 +0000
Message-ID: <293191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293191
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`imread` [is broken](https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.imread.x86_64-linux/all) since 2024-01-14.

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python3Packages.imread*
```
nix-build -A python3Packages.imread
```
### Build log
```
TypeError: imread() missing 1 required positional argument: 'filename'
error: builder for '/nix/store/8693qmvz1kgr86scgcr7jgjsdvlg44gk-python3.11-python-imread-0.7.5.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/unittest/loader.py", line 465, in _find_test_path
       >     tests = self.loadTestsFromModule(package, pattern=pattern)
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/fvd6iz7hbcnns1jpfg8kkrm7m25vl3ii-python3.11-setuptools-69.0.3/lib/python3.11/site-packages/setuptools/command/test.py", line 57, in loadTestsFromModule
       >     tests.append(self.loadTestsFromName(submodule))
       >                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/python3.11/unittest/loader.py", line 217, in loadTestsFromName
       >     test = obj()
       >            ^^^^^
       > TypeError: imread() missing 1 required positional argument: 'filename'
       For full logs, run 'nix log /nix/store/8693qmvz1kgr86scgcr7jgjsdvlg44gk-python3.11-python-imread-0.7.5.drv'.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@luispedro @mweinelt

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.20240218.e0da498`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293191
