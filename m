From: "Tim-Wsm" <Tim-Wsm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tests.cc-multilib-clang
Date: Sun, 09 Feb 2025 23:03:50 +0000
Message-ID: <380752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380752
X-GitHub-Login: Tim-Wsm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
$ nix build nixpkgs#tests.cc-multilib-clang
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287927584

### Relevant log output

```console
error: builder for '/nix/store/nswfg4h1mw3dglhiljvgv7mb1nfm1hbw-cc-multilib-test.drv' failed with exit code 1;
       last 25 log lines:
       > extra flags before to /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin/clang++:
       >   ''
       > original flags to /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin/clang++:
       >   -v
       > extra flags after to /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin/clang++:
       >   ''
       > clang version 19.1.7
       > Target: x86_64-unknown-linux-gnu
       > Thread model: posix
       > InstalledDir: /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin
       > checking whether compiler builds valid C binaries...
       >  ok
       > checking whether compiler builds valid 32bit C binaries...
       >  /nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
       > /nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
       > /nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
       > /nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
       > ok
       > checking whether compiler builds valid 64bit C binaries...
       >  ok
       > checking whether compiler builds valid 32bit C++ binaries...
       >  /nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: cannot find -lstdc++: No such file or directory
       > /nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
       > /nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
       > clang++: error: linker command failed with exit code 1 (use -v to see invocation)
       For full logs, run 'nix log /nix/store/nswfg4h1mw3dglhiljvgv7mb1nfm1hbw-cc-multilib-test.drv'.

-----------------------------------------------------------------------
nix log /nix/store/nswfg4h1mw3dglhiljvgv7mb1nfm1hbw-cc-multilib-test.drv


HARDENING: disabled flags: pacret pie stackclashprotection fortify3 shadowstack trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin/clang:
  ''
original flags to /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin/clang:
  -v
extra flags after to /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin/clang:
  ''
clang version 19.1.7
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin
HARDENING: disabled flags: pacret pie stackclashprotection fortify3 shadowstack trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin/clang++:
  ''
original flags to /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin/clang++:
  -v
extra flags after to /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin/clang++:
  ''
clang version 19.1.7
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/2kwyhb62gfj00403q9p8fbj0gag96bzv-clang-19.1.7/bin
checking whether compiler builds valid C binaries...
 ok
checking whether compiler builds valid 32bit C binaries...
 /nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
ok
checking whether compiler builds valid 64bit C binaries...
 ok
checking whether compiler builds valid 32bit C++ binaries...
 /nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: cannot find -lstdc++: No such file or directory
/nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
/nix/store/5h5ghy2qf6l91l52j6m5vx473zi38vc3-binutils-2.43.1/bin/ld: skipping incompatible /nix/store/v5h01qmqjbhj3ysrd1li9364fcnlap2k-xgcc-14-20241116-libgcc/lib/libgcc_s.so.1 when searching for libgcc_s.so.1
clang++: [0;1;31merror: [0m[1mlinker command failed with exit code 1 (use -v to see invocation)[0m
```

### Additional context

According to Hydra this package has been failing to build since 2023-10-22 06:13:50 . 

The test is currently disabled (see `pkgs/top-level/release.nix` line 229), however `nixpkgs-review` marks this package as a build error on a recent of  pull request of mine (https://github.com/NixOS/nixpkgs/pull/380373) . I suspect that  `nixpkgs-review`  tries to build this package because I've changed one of the inputs of the test.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`


### Notify maintainers

Since this is a failing test for clang, I'm tagging all currently active maintainers of the `clang` package.

@Ericson2314 
@alyssais 
@RossComputerGuy 
@rrbutani 
@sternenseemann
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380752
