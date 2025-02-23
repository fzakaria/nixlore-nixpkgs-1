From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: libbytesize
Date: Sun, 23 Feb 2025 18:50:08 +0000
Message-ID: <384581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384581
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

2ff53fe64443980e139eaa286017f53f88336dd0

### Introduction

Building libbytesize multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A libbytesize && nix-build '<nixpkgs>' -A libbytesize --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#libbytesize && nix build nixpkgs#libbytesize --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A libbytesize)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#libbytesize)
```
### Diffoscope log
```console
--- /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11
+++ /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11.check
│   --- /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11/lib
├── +++ /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11.check/lib
│ │   --- /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11/lib/python3.12
│ ├── +++ /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11.check/lib/python3.12
│ │ │   --- /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11/lib/python3.12/site-packages
│ │ ├── +++ /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11.check/lib/python3.12/site-packages
│ │ │ │   --- /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11/lib/python3.12/site-packages/bytesize
│ │ │ ├── +++ /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11.check/lib/python3.12/site-packages/bytesize
│ │ │ │ │   --- /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11/lib/python3.12/site-packages/bytesize/__pycache__
│ │ │ │ ├── +++ /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11.check/lib/python3.12/site-packages/bytesize/__pycache__
│ │ │ │ │ │   --- /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11/lib/python3.12/site-packages/bytesize/__pycache__/__init__.cpython-312.pyc
│ │ │ │ │ ├── +++ /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11.check/lib/python3.12/site-packages/bytesize/__pycache__/__init__.cpython-312.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x4d6dbb67 (Sun Feb 23 18:47:41 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0xc4a29767 (Mon Jan 27 15:14:12 2025 UTC)
│ │ │ │ │ │ │  files sz: 265
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 679 bytes)
│ │ │ │ │ │   --- /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11/lib/python3.12/site-packages/bytesize/__pycache__/bytesize.cpython-312.pyc
│ │ │ │ │ ├── +++ /nix/store/pv4c83q0w1dpxpvj0dy09x461n6nxqs8-libbytesize-2.11.check/lib/python3.12/site-packages/bytesize/__pycache__/bytesize.cpython-312.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x4d6dbb67 (Sun Feb 23 18:47:41 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0xc5a29767 (Mon Jan 27 15:14:13 2025 UTC)
│ │ │ │ │ │ │  files sz: 20428
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 33565 bytes)
```
### Notify maintainers

It seems this package is unmaintained. Perhaps we should consider notifying maintainers of packages that depend on this packages.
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384581
