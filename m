From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: qt6.qtbase, qt6.qtquick3d
Date: Sat, 17 May 2025 13:04:01 +0000
Message-ID: <407945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407945
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

adaa24fbf467

### Introduction

Building qt6.qtbase multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A qt6.qtbase && nix-build '<nixpkgs>' -A qt6.qtbase --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#qt6.qtbase && nix build nixpkgs#qt6.qtbase --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A qt6.qtbase)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#qt6.qtbase)
```
### Diffoscope log
```console
--- /nix/store/5l0yz4j4v20mywxr57j8xchqkmad6q6f-qtbase-6.9.0
+++ /nix/store/5l0yz4j4v20mywxr57j8xchqkmad6q6f-qtbase-6.9.0.check/
│   --- /nix/store/5l0yz4j4v20mywxr57j8xchqkmad6q6f-qtbase-6.9.0/lib
├── +++ /nix/store/5l0yz4j4v20mywxr57j8xchqkmad6q6f-qtbase-6.9.0.check/lib
│ │   --- /nix/store/5l0yz4j4v20mywxr57j8xchqkmad6q6f-qtbase-6.9.0/lib/libQt6Widgets.so.6.9.0
│ ├── +++ /nix/store/5l0yz4j4v20mywxr57j8xchqkmad6q6f-qtbase-6.9.0.check/lib/libQt6Widgets.so.6.9.0
│ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.property
│ │ │    Owner                Data size 	Description
│ │ │    GNU                  0x00000030	NT_GNU_PROPERTY_TYPE_0	     Properties: x86 feature: IBT, SHSTK, x86 feature used: x86, XMM, x86 ISA used: x86-64-baseline
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │    Owner                Data size 	Description
│ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: 250b2e491b11385cf717c0fcfd0605fd0874d4ea
│ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: 1f87f00425416c9fc8c74358554f35fca05eafd1
```
and for qtquick3d:
```
--- /nix/store/f6zcd9dwgjdhhrwf1s3jhi583hqnyjrq-qtquick3d-6.9.0
+++ /nix/store/f6zcd9dwgjdhhrwf1s3jhi583hqnyjrq-qtquick3d-6.9.0.check
│   --- /nix/store/f6zcd9dwgjdhhrwf1s3jhi583hqnyjrq-qtquick3d-6.9.0/lib
├── +++ /nix/store/f6zcd9dwgjdhhrwf1s3jhi583hqnyjrq-qtquick3d-6.9.0.check/lib
│ │   --- /nix/store/f6zcd9dwgjdhhrwf1s3jhi583hqnyjrq-qtquick3d-6.9.0/lib/libQt6Quick3DHelpers.so.6.9.0
│ ├── +++ /nix/store/f6zcd9dwgjdhhrwf1s3jhi583hqnyjrq-qtquick3d-6.9.0.check/lib/libQt6Quick3DHelpers.so.6.9.0
│ │┄ File has been modified after NT_GNU_BUILD_ID has been applied.
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.property
│ │ │    Owner                Data size 	Description
│ │ │    GNU                  0x00000030	NT_GNU_PROPERTY_TYPE_0	     Properties: x86 feature: IBT, SHSTK, x86 feature used: x86, XMM, x86 ISA used: x86-64-baseline
│ │ │  
│ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │    Owner                Data size 	Description
│ │ │ +  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: 1cda72e62fa76b9333ebc81288717e8b24998979
│ │ │ -  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)	   Build ID: e2fa9a5c8f52dad967994c51076d50315e1fa527
```
### Notify maintainers

@NickCao @LunNova @NixOS/qt-kde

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407945
