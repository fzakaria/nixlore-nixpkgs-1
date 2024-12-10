From: "LongHairedHacker" <LongHairedHacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stdenv on armv6l-linux (bootstrap tarball outdated ?)
Date: Tue, 10 Dec 2024 18:52:16 +0000
Message-ID: <364009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364009
X-GitHub-Login: LongHairedHacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Add `armv6l-linux` to extra-platforms and try to build anything on for `armv6l-linux`:
`nix-build '<nixpkgs>' --quiet -A stdenv --system armv6l-linux --attr hello`

## Build log

Build Log
```
Detected Bash version that isn't supported by Nixpkgs (4.4.23(1)-release)
Please install Bash 5 or greater to continue.
error: builder for '/nix/store/cl6fcw4hliar8wbpwzx2j8wgbz6zyqk7-bootstrap-stage0-glibc-bootstrapFiles.drv' failed with exit code 1;
       last 2 log lines:
       > Detected Bash version that isn't supported by Nixpkgs (4.4.23(1)-release)
       > Please install Bash 5 or greater to continue.
       For full logs, run 'nix log /nix/store/cl6fcw4hliar8wbpwzx2j8wgbz6zyqk7-bootstrap-stage0-glibc-bootstrapFiles.drv'.
error: 1 dependencies of derivation '/nix/store/dvhb76lyrvl103hbk5n4z4maialgqz8r-bootstrap-stage-xgcc-gcc-wrapper-.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jw9kabvs2244q63jw0vwhl29yh5975ny-bootstrap-stage0-glibc-iconv-bootstrapFiles.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dxnmxg91jmncd5kkzxv9j1man34cbcak-bootstrap-stage1-gcc-wrapper-.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mhp2vyxgjhlbb8m31ji09zd6ifyckb0z-bootstrap-stage2-gcc-wrapper-13.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/49a99wr1yydn2gfgkwxlg7753jksbagh-glibc-2.40-36.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pgf9z2d5q0fq47yykfjcx8g2h90lvbma-perl-5.40.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p6aps6vpd97b4ixvhhnzqn7hwq40grrz-bison-3.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cfck3ngc1v7pq8sj4d1nvw444jpj2jcx-bootstrap-stage-xgcc-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/al4l5gvdjza0i98ixglhzbwamrkjhqjj-bootstrap-stage1-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9r07naz168b4m2zzsnhp21l6bw69p739-bootstrap-stage2-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4i6ajm5b3hh8qgfg8vphmbgmw4b3y2nz-bootstrap-stage3-gcc-wrapper-13.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bd4rm4bw41pmcj2fzhazsr6lz3mn1vmi-bootstrap-stage4-gcc-wrapper-13.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/78iv2idmsrwxgd7g6wq9xay0w80kk8ja-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n1r5gmg6yx4qvfynj8q1x54vzczsll1g-stdenv-linux.drv' failed to build
error: build of '/nix/store/2z8h4rlkai299pcqq7nlwl3nbnjyyr99-hello-2.12.1.drv', '/nix/store/n1r5gmg6yx4qvfynj8q1x54vzczsll1g-stdenv-linux.drv' failed
```
## Additional context

This issue looks somewhat similar to https://github.com/NixOS/nixpkgs/issues/353403.

I hope my reproducer is correct.
I started out with a [larger one](https://forgejo.zenerdio.de/sebastian/nixos-raspi-sdcard/src/commit/f8dc8430739d4cdec648ba0ce047673f4de61a6d#readme) and I tried to narrow it down.
It still reproduces the issue on my two machines.

The issue is reproducible on master (I tried dea044a) as well as `nixos-24.11`.

Unqualified poking around
```
nix derivation show /nix/store/cl6fcw4hliar8wbpwzx2j8wgbz6zyqk7-bootstrap-stage0-glibc-bootstrapFiles.drv^*
{
  "/nix/store/cl6fcw4hliar8wbpwzx2j8wgbz6zyqk7-bootstrap-stage0-glibc-bootstrapFiles.drv": {
    "args": [
      "-e",
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "builder": "/nix/store/6y3as2dywvlljmkdn9qgwbsw6wi1ch5d-bootstrap-tools/bin/bash",
    "env": {
      "__structuredAttrs": "",
      "buildCommand": "mkdir -p $out\nln -s /nix/store/6y3as2dywvlljmkdn9qgwbsw6wi1ch5d-bootstrap-tools/lib $out/lib\nln -s /nix/store/6y3as2dywvlljmkdn9qgwbsw6wi1ch5d-bootstrap-tools/include-glibc $out/include\n",
      "buildInputs": "",
      "builder": "/nix/store/6y3as2dywvlljmkdn9qgwbsw6wi1ch5d-bootstrap-tools/bin/bash",
      "cmakeFlags": "",
      "configureFlags": "",
      "depsBuildBuild": "",
      "depsBuildBuildPropagated": "",
      "depsBuildTarget": "",
      "depsBuildTargetPropagated": "",
      "depsHostHost": "",
      "depsHostHostPropagated": "",
      "depsTargetTarget": "",
      "depsTargetTargetPropagated": "",
      "doCheck": "",
      "doInstallCheck": "",
      "enableParallelBuilding": "1",
      "enableParallelChecking": "1",
      "enableParallelInstalling": "1",
      "mesonFlags": "",
      "name": "bootstrap-stage0-glibc-bootstrapFiles",
      "nativeBuildInputs": "",
      "out": "/nix/store/ki6gpqja1mqqb7jcp72wdx023ifcgq1n-bootstrap-stage0-glibc-bootstrapFiles",
      "outputs": "out",
      "patches": "",
      "pname": "bootstrap-stage0-glibc",
      "propagatedBuildInputs": "",
      "propagatedNativeBuildInputs": "",
      "stdenv": "/nix/store/nacqxy7i8zbzgrzcxgnkhinknlwsbwfp-bootstrap-stage0-stdenv-linux",
      "strictDeps": "1",
      "system": "armv6l-linux",
      "version": "bootstrapFiles"
    },
    "inputDrvs": {
      "/nix/store/rbz3pa4d72lkzcmk002vm0qydf1w47cb-bootstrap-stage0-stdenv-linux.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      },
      "/nix/store/wpdlkrqzpwxhqpqjnjkwhp3js3rny41a-bootstrap-tools.drv": {
        "dynamicOutputs": {},
        "outputs": [
          "out"
        ]
      }
    },
    "inputSrcs": [
      "/nix/store/v6x3cs394jgqfbi0a42pam708flxaphh-default-builder.sh"
    ],
    "name": "bootstrap-stage0-glibc-bootstrapFiles",
    "outputs": {
      "out": {
        "path": "/nix/store/ki6gpqja1mqqb7jcp72wdx023ifcgq1n-bootstrap-stage0-glibc-bootstrapFiles"
      }
    },
    "system": "armv6l-linux"
  }
}
```
The builder that's mentioned in the error message appears to be `/nix/store/6y3as2dywvlljmkdn9qgwbsw6wi1ch5d-bootstrap-tools/bin/bash.`
```
$ /nix/store/6y3as2dywvlljmkdn9qgwbsw6wi1ch5d-bootstrap-tools/bin/bash --version
GNU bash, version 4.4.23(1)-release (armv6l-unknown-linux-gnueabihf)
Copyright (C) 2016 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>

This is free software; you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
```
## Metadata

First system:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.3-arch1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/sebastian/.nix-defexpr/channels/nixpkgs`

Second system:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/chan

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364009
