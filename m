From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: qt6.qtwebsockets, qt6.qtshadertools, qt6.qtsvg, qt6.qtbase, qt6.qtdeclarative, qt6.qtwebengine, qt6.qt5compat, ...
Date: Wed, 16 Apr 2025 16:53:43 +0000
Message-ID: <399261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399261
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

9115088d5334

### Introduction

Building **qt6.qtwebsockets** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A qt6.qtwebsockets && nix-build '<nixpkgs>' -A qt6.qtwebsockets --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#qt6.qtwebsockets && nix build nixpkgs#qt6.qtwebsockets --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A qt6.qtwebsockets)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#qt6.qtwebsockets)
```
### Diffoscope log
```console
--- /nix/store/w987h4wjzvqs0vv9s7m71zmawvcplvn6-qtwebsockets-6.9.0
+++ /nix/store/w987h4wjzvqs0vv9s7m71zmawvcplvn6-qtwebsockets-6.9.0.check/
│   --- /nix/store/w987h4wjzvqs0vv9s7m71zmawvcplvn6-qtwebsockets-6.9.0/modules
├── +++ /nix/store/w987h4wjzvqs0vv9s7m71zmawvcplvn6-qtwebsockets-6.9.0.check/modules
│ │   --- /nix/store/w987h4wjzvqs0vv9s7m71zmawvcplvn6-qtwebsockets-6.9.0/modules/WebSockets.json
│ ├── +++ /nix/store/w987h4wjzvqs0vv9s7m71zmawvcplvn6-qtwebsockets-6.9.0.check/modules/WebSockets.json
│ │ ├── Pretty-printed
│ │ │┄ Similarity: 0.99%
│ │ │┄ Differences: {"'platforms'": "{0: {'version': '6.6.71'}}"}
│ │ │ @@ -7,14 +7,14 @@
│ │ │              "name": "Linux",
│ │ │              "targets": [
│ │ │                  {
│ │ │                      "abi": "x86_64-little_endian-lp64",
│ │ │                      "architecture": "x86_64"
│ │ │                  }
│ │ │              ],
│ │ │ +            "version": "6.12.22"
│ │ │ -            "version": "6.6.71"
│ │ │          }
│ │ │      ],
│ │ │      "repository": "qtwebsockets",
│ │ │      "schema_version": 2,
│ │ │      "version": "6.9.0"
│ │ │  }
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 473       	Blocks: 8          IO Block: 4096   regular file
│ │ │ -  Size: 472       	Blocks: 8          IO Block: 4096   regular file
│ │ │  Device: 254,0	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
### Notify maintainers

@NickCao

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399261
