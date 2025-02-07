From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: llvmPackages.libunwind
Date: Fri, 07 Feb 2025 05:27:28 +0000
Message-ID: <379993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379993
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

With an up to date checkout of nixpkgs master branch:
1. nix build ".#pkgsCross.ucrtAarch64.llvmPackages.libunwind"
2. 

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> -- Installing: /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev/include/__libunwind_config.h
       > -- Installing: /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev/include/libunwind.h
       > -- Installing: /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev/include/libunwind.modulemap
       > -- Installing: /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev/include/mach-o/compact_unwind_encoding.h
       > -- Installing: /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev/include/unwind_arm_ehabi.h
       > -- Installing: /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev/include/unwind_itanium.h
       > -- Installing: /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev/include/unwind.h
       > -- Installing: /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/lib/libunwind.dll.a
       > -- Installing: /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/bin/libunwind.dll
       > -- Installing: /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/lib/libunwind.a
       > Running phase: fixupPhase
       > DLLPATH='/nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/bin:/nix/store/7p8vlx8yqfzcprdq3y5xarv3xly9lhx6-compiler-rt-libc-aarch64-w64-mingw32-19.1.7/lib'
       > Created 0 DLL link(s) in /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7
       > checking for references to /build/ in /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7...
       > patching script interpreter paths in /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7
       > stripping (with command aarch64-w64-mingw32-strip and flags -S -p) in  /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/lib /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/bin
       > Not linking DLLs in the non-existent folder /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev
       > checking for references to /build/ in /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev...
       > patching script interpreter paths in /nix/store/n5p0livmsx0mf0w1yy36d7vfdcyngqk4-libunwind-aarch64-w64-mingw32-19.1.7-dev
       > the symlink /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/lib/libunwind_shared.so is broken, it points to /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/lib/libunwind.so (which is missing)
       > rewriting symlink /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/lib/libunwind_shared.so to be relative to /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7
       > ERROR: noBrokenSymlinks: the symlink /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/lib/libunwind_shared.so points to a missing target /nix/store/snp0g2ixghcvlyhn0d643qlj27i2wl0v-libunwind-aarch64-w64-mingw32-19.1.7/lib/libunwind.so
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
```

### Additional context

This seems to be a problem limited to the MinGW targets and likely appears in the other Windows based targets. I specifically was trying to build Arm64 versions of the openssl library. However, the build failure in libunwind during LLVM build tripped me up.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(greg): `""`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`


### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379993
