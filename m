From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: python3Packages.typeguard
Date: Mon, 24 Feb 2025 08:14:24 +0000
Message-ID: <384704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384704
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

2ff53fe64443980e139eaa286017f53f88336dd0

### Introduction

Building python3Packages.typeguard multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A python3Packages.typeguard && nix-build '<nixpkgs>' -A python3Packages.typeguard --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#python3Packages.typeguard && nix build nixpkgs#python3Packages.typeguard --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A python3Packages.typeguard)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#python3Packages.typeguard)
```
### Diffoscope log
```console
--- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1
+++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check
│   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib
├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib
│ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12
│ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12
│ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages
│ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages
│ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard
│ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard
│ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__
│ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/__init__.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/__init__.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 2071
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 2084 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_checkers.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_checkers.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 34726
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 38706 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_config.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_config.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 2846
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 2112 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_decorators.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_decorators.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 9069
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 7733 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_exceptions.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_exceptions.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 1121
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 2395 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_functions.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_functions.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 10221
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 10284 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_importhook.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_importhook.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 6389
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 8101 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_memo.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_memo.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 1303
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 995 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_suppression.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_suppression.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 2266
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 2715 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_transformer.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_transformer.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 44220
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 50229 bytes)
│ │ │ │ │ │   --- /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1/lib/python3.12/site-packages/typeguard/__pycache__/_utils.cpython-312.opt-2.pyc
│ │ │ │ │ ├── +++ /nix/store/b24jwald5jm6rxyjidqmwfixk1m10q72-python3.12-typeguard-4.4.1.check/lib/python3.12/site-packages/typeguard/__pycache__/_utils.cpython-312.opt-2.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x3329bc67 (Mon Feb 24 08:09:23 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x40699767 (Mon Jan 27 11:08:48 2025 UTC)
│ │ │ │ │ │ │  files sz: 5145
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 7131 bytes)
```
### Notify maintainers

This package seems unmaintained. Perhaps we should notify maintainers of packages that use this package.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384704
