From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: seabios
Date: Mon, 24 Feb 2025 09:14:05 +0000
Message-ID: <384713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384713
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

2ff53fe64443980e139eaa286017f53f88336dd0

### Introduction

Building **seabios** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A seabios && nix-build '<nixpkgs>' -A seabios --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#seabios && nix build nixpkgs#seabios --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A seabios)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#seabios)
```
### Diffoscope log
```console
--- /nix/store/x4lihpyj4hv4s9anvfxyid3qqqr5prdf-seabios-1.16.3
+++ /nix/store/x4lihpyj4hv4s9anvfxyid3qqqr5prdf-seabios-1.16.3.check
│   --- /nix/store/x4lihpyj4hv4s9anvfxyid3qqqr5prdf-seabios-1.16.3/share
├── +++ /nix/store/x4lihpyj4hv4s9anvfxyid3qqqr5prdf-seabios-1.16.3.check/share
│ │   --- /nix/store/x4lihpyj4hv4s9anvfxyid3qqqr5prdf-seabios-1.16.3/share/seabios
│ ├── +++ /nix/store/x4lihpyj4hv4s9anvfxyid3qqqr5prdf-seabios-1.16.3.check/share/seabios
│ │ │   --- /nix/store/x4lihpyj4hv4s9anvfxyid3qqqr5prdf-seabios-1.16.3/share/seabios/Csm16.bin
│ │ ├── +++ /nix/store/x4lihpyj4hv4s9anvfxyid3qqqr5prdf-seabios-1.16.3.check/share/seabios/Csm16.bin
│ │ │ @@ -11286,16 +11286,16 @@
│ │ │  0002c150: 0000 0000 0000 0000 0000 0000 0200 0002  ................
│ │ │  0002c160: 0008 0100 0000 0000 0400 0000 0000 0000  ................
│ │ │  0002c170: 0000 0000 ea00 0e00 ae00 0e00 0000 0000  ................
│ │ │  0002c180: 4fe7 0d00 d7e6 0d00 170f 0e00 0000 0000  O...............
│ │ │  0002c190: eae6 0d00 8000 0e00 d9fc 0d00 0000 0000  ................
│ │ │  0002c1a0: c4e6 0d00 6690 6690 6690 6690 6690 6690  ....f.f.f.f.f.f.
│ │ │  0002c1b0: 6690 6690 6690 6690 6690 6690 6690 6690  f.f.f.f.f.f.f.f.
│ │ │ -0002c1c0: 3f2d 3230 3235 3031 3238 5f30 3233 3130  ?-20250128_02310
│ │ │ -0002c1d0: 312d 6c6f 6361 6c68 6f73 742d 6e69 7870  1-localhost-nixp
│ │ │ +0002c1c0: 3f2d 3230 3235 3032 3234 5f30 3930 3834  ?-20250224_09084
│ │ │ +0002c1d0: 362d 6c6f 6361 6c68 6f73 742d 6e69 7870  6-localhost-nixp
│ │ │  0002c1e0: 6b67 7300 0000 0000 0000 0000 0000 0000  kgs.............
│ │ │  0002c1f0: 0000 0000 0066 9090 0000 0000 0000 0000  .....f..........
│ │ │  0002c200: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  0002c210: 0000 0000 0000 0000 0000 0000 0000 0000  ................
│ │ │  0002c220: 0000 0000 0000 0000 0000 0000 0066 9066  .............f.f
│ │ │  0002c230: 9066 9066 9066 9066 9066 9066 9066 9090  .f.f.f.f.f.f.f..
│ │ │  0002c240: 31c0 803d 784f 0f00 0275 0c31 c083 3d68  1..=xO...u.1..=h
```
### Notify maintainers

@SigmaSquadron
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384713
