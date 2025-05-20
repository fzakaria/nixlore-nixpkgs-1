From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: libapparmor
Date: Tue, 20 May 2025 10:59:58 +0000
Message-ID: <409032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409032
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

adaa24fbf467

### Introduction

Building **libapparmor** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A libapparmor && nix-build '<nixpkgs>' -A libapparmor --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#libapparmor && nix build nixpkgs#libapparmor --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A libapparmor)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#libapparmor)
```
### Diffoscope log
```console
--- /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0
+++ /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0.check
│   --- /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0/lib
├── +++ /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0.check/lib
│ │   --- /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0/lib/python3.12
│ ├── +++ /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0.check/lib/python3.12
│ │ │   --- /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0/lib/python3.12/site-packages
│ │ ├── +++ /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0.check/lib/python3.12/site-packages
│ │ │ │   --- /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0/lib/python3.12/site-packages/LibAppArmor
│ │ │ ├── +++ /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0.check/lib/python3.12/site-packages/LibAppArmor
│ │ │ │ │   --- /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0/lib/python3.12/site-packages/LibAppArmor/__pycache__
│ │ │ │ ├── +++ /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0.check/lib/python3.12/site-packages/LibAppArmor/__pycache__
│ │ │ │ │ │   --- /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0/lib/python3.12/site-packages/LibAppArmor/__pycache__/LibAppArmor.cpython-312.pyc
│ │ │ │ │ ├── +++ /nix/store/mxqp7r5bvw5qr19anriql0x1zhnr97f4-libapparmor-4.1.0.check/lib/python3.12/site-packages/LibAppArmor/__pycache__/LibAppArmor.cpython-312.pyc
│ │ │ │ │ │ ├── Python bytecode
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  magic:    0xcb0d0d0a
│ │ │ │ │ │ │ +moddate:  0x35582c68 (Tue May 20 10:23:49 2025 UTC)
│ │ │ │ │ │ │ -moddate:  0x99400c68 (Sat Apr 26 02:10:33 2025 UTC)
│ │ │ │ │ │ │  files sz: 10686
│ │ │ │ │ │ │  code:     starts at offset 16 (size: 16613 bytes)
```
### Notify maintainers

@ju1m @thoughtpolice @LordGrimmauld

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409032
