From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: meson (on NixOS-WSL)
Date: Thu, 10 Jul 2025 01:28:12 +0000
Message-ID: <423932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423932
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

db1e62b7c0d53381be53c9154c1afbb82c655867

### Introduction

Building **meson** multiple times does not yield bit-by-bit identical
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
nix build nixpkgs#meson && nix build nixpkgs#meson --rebuild --keep-failed
```

```
>     raise MesonException(f'Clock skew detected. File {absf} has a time stamp {delta:.4f}s in the future.')
       > mesonbuild.utils.core.MesonException: Clock skew detected. File /build/source/b f06201a9bf/../test cases/native/9 override with exe/meson.build has a time stamp 0.6123s in the future.
       > ninja: error: rebuilding 'build.ninja': subcommand failed
       >
       >
       >
       > Total passed tests:  466
       > Total failed tests:  14
       > Total skipped tests: 108
       >
       > All failures:
       >   -> common: 68 should fail
       >   -> common: 70 external test program
       >   -> common: 164 dependency factory
       >   -> common: 165 get project license
       >   -> common: 168 preserve gendir
       >   -> common: 247 deprecated option    (c1=false c2=a,b c3=a,b c4=true c5=auto c6=false c8=/foo)
       >   -> common: 248 install_emptydir
       >   -> common: 249 install_symlink
       >   -> common: 252 install data structured
       >   -> native: 2 global arg
       >   -> native: 3 pipeline
       >   -> native: 6 add language
       >   -> native: 8 external program shebang parsing
       >   -> native: 9 override with exe
       For full logs, run 'nix log /nix/store/bd1va0rl0kvabjx0z6qmgvscwz3yadyi-meson-1.8.0.drv'.
```

### Diffoscope log

```console

```

### Notify maintainers

@alyssais 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/423932
