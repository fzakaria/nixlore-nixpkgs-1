From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yabridge failing to build during initial mesonConfigurePhase
Date: Wed, 18 Jun 2025 16:16:42 +0000
Message-ID: <417905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417905
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Select yabridge for installation via whichever method.
2. Build fails immediately during mesonConfigurePhase with the error below.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300550948

### Relevant log output

```console
error: builder for '/nix/store/j76w87vf6grjah7lw8f69a4kyhvhaci5-yabridge-5.1.1.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > mesonConfigurePhase flags: --prefix=/nix/store/s6f0cczaj0p5zp3py1bzz6ijdrq62h4y-yabridge-5.1.1 --libdir=/nix/store/s6f0cczaj0p5zp3py1bzz6ijdrq62h4y-yabridge-5.1.1/lib --libexecdir=/nix/store/s6f0cczaj0p5zp3py1bzz6ijdrq62h4y-yabridge-5.1.1/libexec --bindir=/nix/store/s6f0cczaj0p5zp3py1bzz6ijdrq62h4y-yabridge-5.1.1/bin --sbindir=/nix/store/s6f0cczaj0p5zp3py1bzz6ijdrq62h4y-yabridge-5.1.1/sbin --includedir=/nix/store/s6f0cczaj0p5zp3py1bzz6ijdrq62h4y-yabridge-5.1.1/include --mandir=/nix/store/s6f0cczaj0p5zp3py1bzz6ijdrq62h4y-yabridge-5.1.1/share/man --infodir=/nix/store/s6f0cczaj0p5zp3py1bzz6ijdrq62h4y-yabridge-5.1.1/share/info --localedir=/nix/store/s6f0cczaj0p5zp3py1bzz6ijdrq62h4y-yabridge-5.1.1/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain --cross-file cross-wine.conf -Dbitbridge=true -Dtomlplusplus:generate_cmake_config=false
       > DEPRECATION: "pkgconfig" entry is deprecated and should be replaced by "pkg-config"
       > The Meson build system
       > Version: 1.8.0
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: cross build
       > Project name: yabridge
       > Project version: 5.1.1
       > C++ compiler for the host machine: wineg++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
       > C++ linker for the host machine: wineg++ ld.bfd 2.44
       > C++ compiler for the build machine: c++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
       > C++ linker for the build machine: c++ ld.bfd 2.44
       > Build machine cpu family: x86_64
       > Build machine cpu: x86_64
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Target machine cpu family: x86_64
       > Target machine cpu: x86_64
       >
       > meson.build:23:48: ERROR: Option build.cpp_args does not exist.
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run:
         nix log /nix/store/j76w87vf6grjah7lw8f69a4kyhvhaci5-yabridge-5.1.1.drv
```

### Additional context

_No response_

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.11, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`
```

### Notify maintainers

@kira-bruneau 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417905
