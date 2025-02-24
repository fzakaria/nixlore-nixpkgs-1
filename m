From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: python3Packages.pydantic-core
Date: Mon, 24 Feb 2025 09:07:23 +0000
Message-ID: <384709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384709
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

2ff53fe64443980e139eaa286017f53f88336dd0

### Introduction

Building **python3Packages.pydantic-core** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A python3Packages.pydantic-core && nix-build '<nixpkgs>' -A python3Packages.pydantic-core --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#python3Packages.pydantic-core && nix build nixpkgs#python3Packages.pydantic-core --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A python3Packages.pydantic-core)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#python3Packages.pydantic-core)
```
### Diffoscope log
```console
--- /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2
+++ /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2.check
│   --- /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2/lib
├── +++ /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2.check/lib
│ │   --- /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2/lib/python3.12
│ ├── +++ /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2.check/lib/python3.12
│ │ │   --- /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2/lib/python3.12/site-packages
│ │ ├── +++ /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2.check/lib/python3.12/site-packages
│ │ │ │   --- /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2/lib/python3.12/site-packages/pydantic_core-2.27.2.dist-info
│ │ │ ├── +++ /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2.check/lib/python3.12/site-packages/pydantic_core-2.27.2.dist-info
│ │ │ │ │   --- /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2/lib/python3.12/site-packages/pydantic_core-2.27.2.dist-info/RECORD
│ │ │ │ ├── +++ /nix/store/23400xffc3v2rdkgnb282z1rzshcc6jh-python3.12-pydantic-core-2.27.2.check/lib/python3.12/site-packages/pydantic_core-2.27.2.dist-info/RECORD
│ │ │ │ │┄ Ordering differences only
│ │ │ │ │ @@ -1,10 +1,10 @@
│ │ │ │ │  pydantic_core-2.27.2.dist-info/METADATA,sha256=rqlfxfbY-k1mucDj4GVjYjEcHQLbp3tKThiRYa_7NRk,6585
│ │ │ │ │  pydantic_core-2.27.2.dist-info/WHEEL,sha256=8gWYn88nd1RQWJRgwN2_8e0-omzkmr1VvgptjLgbqws,99
│ │ │ │ │  pydantic_core-2.27.2.dist-info/licenses/LICENSE,sha256=Kv3TDVS01itvSIprzBVG6E7FBh8T9CCcA9ASNIeDeVo,1080
│ │ │ │ │ -pydantic_core/__init__.py,sha256=ZsyyaQjDPHSuRNN2L-pt_PpUTN-m1GEo-Y2WM6RhykE,4198
│ │ │ │ │ -pydantic_core/_pydantic_core.pyi,sha256=aMDpu1nHB2AMtZ5JXNy7k6vOdXEk6p72M6j-2icy7Kw,41434
│ │ │ │ │  pydantic_core/core_schema.py,sha256=rMoHG7VwhVoT0mwGuhG5OLr0qCGetT1VZPCfZF4oHOI,145695
│ │ │ │ │ -pydantic_core/py.typed,sha256=47DEQpj8HBSa-_TImW-5JCeuQeRkm5NMpJWZG3hSuFU,0
│ │ │ │ │  pydantic_core/__pycache__/core_schema.cpython-312.pyc,sha256=gsiQ80wPH2YRk_TiFBlYpKeH4CgxZhOgjN0z0Z3gxr0,146412
│ │ │ │ │ +pydantic_core/__init__.py,sha256=ZsyyaQjDPHSuRNN2L-pt_PpUTN-m1GEo-Y2WM6RhykE,4198
│ │ │ │ │ +pydantic_core/py.typed,sha256=47DEQpj8HBSa-_TImW-5JCeuQeRkm5NMpJWZG3hSuFU,0
│ │ │ │ │ +pydantic_core/_pydantic_core.pyi,sha256=aMDpu1nHB2AMtZ5JXNy7k6vOdXEk6p72M6j-2icy7Kw,41434
│ │ │ │ │  pydantic_core/_pydantic_core.cpython-312-x86_64-linux-gnu.so,sha256=GM-b6gweE5Vzj2NI59BrXbxXtbFDvNRb4Jd8n8TzMaA,4858320
│ │ │ │ │  pydantic_core-2.27.2.dist-info/RECORD,,
```
### Notify maintainers

Unfortunately it appears pydantic-core is currently unmaintained, so pinging maintainers of dependents instead: @wd15 @natsukium @happysalada @sifmelcara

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
GitHub: https://github.com/NixOS/nixpkgs/issues/384709
