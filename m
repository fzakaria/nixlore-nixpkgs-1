From: "WeetHet" <WeetHet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: zls
Date: Tue, 01 Apr 2025 11:30:35 +0000
Message-ID: <395151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395151
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

1750f3c1c89488e2ffdd47cab9d05454dddfb734

### Introduction

Building **zls** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 0. System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"                                                                                        7s
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250327-39fce6e
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
```
### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A zls && nix-build '<nixpkgs>' -A zls --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#zls && nix build nixpkgs#zls --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A zls)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#zls)
```
### Diffoscope log
```console
--- /nix/store/jsazldl0qm2iikh9b0hxwpkab26z99aw-zls-0.14.0
+++ /nix/store/jsazldl0qm2iikh9b0hxwpkab26z99aw-zls-0.14.0.check
│   --- /nix/store/jsazldl0qm2iikh9b0hxwpkab26z99aw-zls-0.14.0/bin
├── +++ /nix/store/jsazldl0qm2iikh9b0hxwpkab26z99aw-zls-0.14.0.check/bin
│ │   --- /nix/store/jsazldl0qm2iikh9b0hxwpkab26z99aw-zls-0.14.0/bin/zls
│ ├── +++ /nix/store/jsazldl0qm2iikh9b0hxwpkab26z99aw-zls-0.14.0.check/bin/zls
│ │ ├── arm64
│ │ │ ├── otool -arch arm64 -V -s __TEXT __const {}
│ │ │ │ @@ -2777,18 +2777,18 @@
│ │ │ │  10022ab90  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022aba0  aa aa aa aa aa aa aa aa  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022abb0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022abc0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022abd0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022abe0  00 00 00 00 00 00 00 00  06 00 00 00 00 00 00 00  |................|
│ │ │ │  10022abf0  0f 00 00 00 00 00 00 00  03 00 00 00 00 00 00 00  |................|
│ │ │ │ +10022ac00  02 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │ -10022ac00  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022ac10  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022ac20  00 00 00 00 00 00 00 00  0f 00 00 00 00 00 00 00  |................|
│ │ │ │ +10022ac30  03 00 00 00 00 00 00 00  02 00 00 00 00 00 00 00  |................|
│ │ │ │ -10022ac30  03 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022ac40  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022ac50  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022ac60  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022ac70  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022ac80  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022ac90  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  10022aca0  01 00 00 00 00 00 00 00  14 00 00 00 00 00 00 00  |................|
│ │ │ ├── otool -arch arm64 -V -s __DATA __const {}
│ │ │ │ @@ -1779,19 +1779,19 @@
│ │ │ │  1002971e0  94 93 25 00 01 00 00 00  11 00 00 00 00 00 00 00  |..%.............|
│ │ │ │  1002971f0  7c ba 25 00 01 00 00 00  08 00 00 00 00 00 00 00  ||.%.............|
│ │ │ │  100297200  72 ba 25 00 01 00 00 00  09 00 00 00 00 00 00 00  |r.%.............|
│ │ │ │  100297210  e0 54 29 00 01 00 00 00  5e 03 00 8e 45 36 40 42  |.T).....^...E6@B|
│ │ │ │  100297220  e7 03 54 51 d0 95 1a 00  00 80 07 00 60 04 80 40  |..TQ........`..@|
│ │ │ │  100297230  c1 83 80 2c 00 00 00 00  00 00 00 00 00 00 00 00  |...,............|
│ │ │ │  100297240  06 00 00 00 00 00 00 00  0f 00 00 00 00 00 00 00  |................|
│ │ │ │ +100297250  03 00 00 00 00 00 00 00  02 00 00 00 00 00 00 00  |................|
│ │ │ │ -100297250  03 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  100297260  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  100297270  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  100297280  0f 00 00 00 00 00 00 00  03 00 00 00 00 00 00 00  |................|
│ │ │ │ +100297290  02 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │ -100297290  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  1002972a0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  1002972b0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  1002972c0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  1002972d0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  1002972e0  00 00 00 00 00 00 00 00  00 00 00 00 00 00 00 00  |................|
│ │ │ │  1002972f0  00 00 00 00 00 00 00 00  01 00 00 00 00 00 00 00  |................|
│ │ │ │  100297300  14 00 00 00 00 00 00 00  00 05 2f 75 73 72 2f 6c  |........../usr/l|
```
### Notify maintainers

@figsoda @moni-dz @0x5a4

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395151
