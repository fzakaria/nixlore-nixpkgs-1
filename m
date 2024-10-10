From: "clempat" <clempat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python `_decimal` module fails to compile on aarch64-darwin
Date: Thu, 10 Oct 2024 06:51:09 +0000
Message-ID: <347676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347676
X-GitHub-Login: clempat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have a project using Python 3.11 and that imports the `_decimal` module, which should come from the Python installation. Using Homebrew does not cause any problems, but as soon as I try with the Nix packages for Python, I get a "module not found" error, and the module file is suffixed with "failed."

### Steps To Reproduce
Steps to reproduce the behavior:
Pre-requisite: I'm not sure if this issue occurs on other architectures, but I am experiencing it on a MacBook M3 Pro.
1. Run `nix-shell -p python311Full --run 'python -c "import _decimal; print(_decimal.__file__)"'`
This command results with:
```console
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named '_decimal'
```
### Expected behavior
A path like we can see with the homebrew version:
```console
❯ $HOMEBREW_PREFIX/bin/python3.11 -c "import _decimal; print(_decimal.__file__)"
/opt/homebrew/Cellar/python@3.11/3.11.10/Frameworks/Python.framework/Versions/3.11/lib/python3.11/lib-dynload/_decimal.cpython-311-darwin.so
```
### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
If I run this command:
`nix-shell -p python311Full --run 'ls $(nix-build -E "with import <nixpkgs> {}; python311Full")/lib/python3.11/lib-dynload/_decimal.*'`
I see the failed suffix:
```console
/nix/store/chfqvjwgv2ak93w1h9wy2nhixbi1h3g8-python3-3.11.9/lib/python3.11/lib-dynload/_decimal.cpython-311-darwin_failed.so
```
### Notify maintainers

@mweinelt @natsukium

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/y4rmd9g036gmgz5xjiplw1zcbi16fqdr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347676
