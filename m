From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: lcevcdec.lib
Date: Wed, 16 Apr 2025 16:10:09 +0000
Message-ID: <399254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399254
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

9115088d53346751ce0868f0bf1971ccd978ce5e

### Introduction

Building **lcevcdec.lib** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A lcevcdec.lib && nix-build '<nixpkgs>' -A lcevcdec.lib --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#lcevcdec.lib && nix build nixpkgs#lcevcdec.lib --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A lcevcdec.lib)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#lcevcdec.lib)
```
### Diffoscope log
```console
--- /nix/store/ngbw2qs8ihqjcl4njqfa3p2g74lp1zg0-lcevcdec-3.3.5-lib
+++ /nix/store/ngbw2qs8ihqjcl4njqfa3p2g74lp1zg0-lcevcdec-3.3.5-lib.check
│   --- /nix/store/ngbw2qs8ihqjcl4njqfa3p2g74lp1zg0-lcevcdec-3.3.5-lib/lib
├── +++ /nix/store/ngbw2qs8ihqjcl4njqfa3p2g74lp1zg0-lcevcdec-3.3.5-lib.check/lib
│ │   --- /nix/store/ngbw2qs8ihqjcl4njqfa3p2g74lp1zg0-lcevcdec-3.3.5-lib/lib/liblcevc_dec_api.so
│ ├── +++ /nix/store/ngbw2qs8ihqjcl4njqfa3p2g74lp1zg0-lcevcdec-3.3.5-lib.check/lib/liblcevc_dec_api.so
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -878,15 +878,15 @@
│ │ │  CC %u, PTS %ld: UNBIND <%s>
│ │ │  unbindMemory
│ │ │  initializeDesc
│ │ │  getRequiredSize
│ │ │  setDescExternal
│ │ │  LCEVCdec-api
│ │ │  refs/tags/3.3.5
│ │ │ +Wed 16 Apr 2025
│ │ │ -Sun 13 Apr 2025
│ │ │  localhost
│ │ │  Head not at head
│ │ │  %s_%dx%d%s
│ │ │  _10bit_p420.yuv
│ │ │  _12bit_p420.yuv
│ │ │  _14bit_p420.yuv
│ │ │  _16bit_p420.yuv
│ │ │ @@ -1023,15 +1023,15 @@
│ │ │    "version":"3.3.5",
│ │ │    "version_major":3,
│ │ │    "version_minor":3,
│ │ │    "version_revision":5,
│ │ │    "version_ahead":None,
│ │ │    "hash":"refs/tags/3.3.5",
│ │ │    "hash_short":"None",
│ │ │ +  "build_date":"Wed 16 Apr 2025",
│ │ │ -  "build_date":"Sun 13 Apr 2025",
│ │ │    "build_machine":"localhost",
│ │ │    "build_user":"nixbld",
│ │ │    "build_dirty":0
│ │ │  Size out of sync! Claims to be %zu, but we're already full and capacity is %zu.
│ │ │  Entry has a previous buffer, but is the head of our list. Head will be reset.
│ │ │  Couldn't find front but list isn't empty.
│ │ │  17ConfigBindingBaseIN9lcevc_dec7decoder13DecoderConfigEE
```
### Notify maintainers

@jopejoe1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399254
