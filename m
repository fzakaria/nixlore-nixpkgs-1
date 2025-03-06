From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: imv
Date: Thu, 06 Mar 2025 04:57:51 +0000
Message-ID: <387495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387495
X-GitHub-Login: nukdokplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version
- Unstable (25.05)

### Steps to reproduce

Build imv with "libnsgif" in it's "withBackends" argument. Like that:
```nix
pkgs.imv.override {
  withBackends = [
    "libtiff"
    "libpng"
    "librsvg"
    "libheif"
    "libjxl"
    "libjpeg"
    "libnsgif"
  ];
};
```
### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/c2bjxirw4ccg22pa241fgyg7s692c7fi-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/wwa0z8w154vfz5h5r8sgy933rzzbpd34-imv-4.5.0 --libdir=/nix/store/wwa0z8w154vfz5h5r8sgy933rzzbpd34-imv-4.5.0/lib --libexecdir=/nix/store/wwa0z8w154vfz5h5r8sgy933rzzbpd34-imv-4.5.0/libexec --bindir=/nix/store/wwa0z8w154vfz5h5r8sgy933rzzbpd34-imv-4.5.0/bin --sbindir=/nix/store/wwa0z8w154vfz5h5r8sgy933rzzbpd34-imv-4.5.0/sbin --includedir=/nix/store/wwa0z8w154vfz5h5r8sgy933rzzbpd34-imv-4.5.0/include --mandir=/nix/store/l7x2d46cni9vv1bd2n873sg30il11nmp-imv-4.5.0-man/share/man --infodir=/nix/store/wwa0z8w154vfz5h5r8sgy933rzzbpd34-imv-4.5.0/share/info --localedir=/nix/store/wwa0z8w154vfz5h5r8sgy933rzzbpd34-imv-4.5.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dwindows=all -Dtest=enabled -Dman=enabled -Dfreeimage=disabled -Dlibheif=enabled -Dlibjpeg=enabled -Dlibjxl=enabled -Dlibnsgif=enabled -Dlibpng=enabled -Dlibrsvg=enabled -Dlibtiff=enabled
[1mThe Meson build system[0m
Version: 1.7.0
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mimv[0m
Project version: [1m4.5.0[0m
C compiler for the host machine: [1mgcc[0m (gcc 14.2.1 "gcc (GCC) 14.2.1 20241116")
C linker for the host machine: [1mgcc[0m ld.bfd 2.43.1
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Program [1mgit[0m found: [1;31mNO[0m
Library [1mm[0m found: [1;32mYES[0m
Found pkg-config: [1;32mYES[0m [1m(/nix/store/601zbsyxn1zqx22yrif9yxa1x450qfc8-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1micu-io[0m found: [1;32mYES[0m [36m75.1[0m
Run-time dependency [1mgl[0m found: [1;32mYES[0m [36m1.2[0m
Run-time dependency [1mpangocairo[0m found: [1;32mYES[0m [36m1.56.1[0m
Run-time dependency [1mthreads[0m found: [1;32mYES[0m
Run-time dependency [1mxkbcommon[0m found: [1;32mYES[0m [36m1.7.0[0m
Run-time dependency [1minih[0m found: [1;32mYES[0m [36m58[0m
Run-time dependency [1mwayland-client[0m found: [1;32mYES[0m [36m1.23.1[0m
Run-time dependency [1mwayland-egl[0m found: [1;32mYES[0m [36m18.1.0[0m
Run-time dependency [1megl[0m found: [1;32mYES[0m [36m1.5[0m
Library [1mrt[0m found: [1;32mYES[0m
Run-time dependency [1mx11[0m found: [1;32mYES[0m [36m1.8.11[0m
Dependency [1mgl[0m found: [1;32mYES[0m [36m1.2[0m [1;34m(cached)[0m
Run-time dependency [1mglu[0m found: [1;32mYES[0m [36m9.0.3[0m
Run-time dependency [1mxcb[0m found: [1;32mYES[0m [36m1.17.0[0m
Run-time dependency [1mxkbcommon-x11[0m found: [1;32mYES[0m [36m1.7.0[0m
Library [1mfreeimage[0m skipped: feature [1mfreeimage[0m disabled
Run-time dependency [1mlibtiff-4[0m found: [1;32mYES[0m [36m4.7.0[0m
Run-time dependency [1mlibpng[0m found: [1;32mYES[0m [36m1.6.46[0m
Run-time dependency [1mlibturbojpeg[0m found: [1;32mYES[0m [36m3.0.4[0m
Run-time dependency [1mlibrsvg-2.0[0m found: [1;32mYES[0m [36m2.59.2[0m
Dependency [1mlibnsgif[0m found: [1;31mNO[0m. Found [36m1.0.0[0m but need: [1m'< 1.0.0'[0m
Did not find CMake 'cmake'
Found CMake: [1;31mNO[0m
Run-time dependency [1mlibnsgif[0m found: [1;31mNO[0m 

meson.build:137:11: [1;31mERROR:[0m Dependency lookup for libnsgif with method 'pkgconfig' failed: Invalid version, need 'libnsgif' ['< 1.0.0'] found '1.0.0'.

A full log can be found at [1m/build/source/build/meson-logs/meson-log.txt[0m
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.17, NixOS, 25.05 (Warbler), 25.05.20250303.ba487db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`

### Notify maintainers

@rnhmjoj @markus1189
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387495
