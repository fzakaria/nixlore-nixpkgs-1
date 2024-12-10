From: "KCN-judu" <KCN-judu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_12.digimend
Date: Tue, 10 Dec 2024 10:34:12 +0000
Message-ID: <363873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363873
X-GitHub-Login: KCN-judu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:
1.add *linuxKernel.packages.linux_6_12.digimend* to flake
2.sudo nixos-rebuild switch --flake .#username

## Build log
```
building the system configuration...
error: builder for '/nix/store/54fn0xwsmspfx9r4swwgc8bm22bgazcv-digimend-13.drv' failed with exit code 2;
       last 22 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rdgi30a0zgyhwqhh2ni2i144kj4y26wh-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash O=\$\(buildRoot\) CC=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/cc HOSTCC=/nix/store/3ix5h74n7ar9950vwzp4dxmil70pmx0k-gcc-wrapper-13.3.0/bin/cc HOSTLD=/nix/store/9bacph866qhmr2zfib1h49jixq5hhd01-binutils-wrapper-2.43.1/bin/ld ARCH=x86_64 KVERSION=6.12.0 KDIR=/nix/store/lacdcr5zi7w59f8xsq4cfi41mzgc6dcn-linux-6.12-dev/lib/modules/6.12.0/build DESTDIR=/nix/store/nmxp5blxhnsldp6lipfcfssjqqi0a28s-digimend-13 INSTALL_MOD_PATH=/nix/store/nmxp5blxhnsldp6lipfcfssjqqi0a28s-digimend-13
       > make -C /nix/store/lacdcr5zi7w59f8xsq4cfi41mzgc6dcn-linux-6.12-dev/lib/modules/6.12.0/build M=/build/source modules
       > make[1]: Entering directory '/nix/store/lacdcr5zi7w59f8xsq4cfi41mzgc6dcn-linux-6.12-dev/lib/modules/6.12.0/build'
       >   CC [M]  /build/source/hid-kye.o
       > /build/source/hid-kye.c:790:25: error: initialization of 'const __u8 * (*)(struct hid_device *, __u8 *, unsigned int *)' {aka 'const unsigned char * (*)(struct hid_device *, unsigned char *, unsigned int *)'} from incompatible pointer type '__u8 * (*)(struct hid_device *, __u8 *, unsigned int *)' {aka 'unsigned char * (*)(struct hid_device *, unsigned char *, unsigned int *)'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >   790 |         .report_fixup = kye_report_fixup,
       >       |                         ^~~~~~~~~~~~~~~~
       > /build/source/hid-kye.c:790:25: note: (near initialization for 'kye_driver.report_fixup')
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/lacdcr5zi7w59f8xsq4cfi41mzgc6dcn-linux-6.12-dev/lib/modules/6.12.0/source/scripts/Makefile.build:229: /build/source/hid-kye.o] Error 1
       > make[2]: *** [/nix/store/lacdcr5zi7w59f8xsq4cfi41mzgc6dcn-linux-6.12-dev/lib/modules/6.12.0/source/Makefile:1936: /build/source] Error 2
       > make[1]: *** [/nix/store/lacdcr5zi7w59f8xsq4cfi41mzgc6dcn-linux-6.12-dev/lib/modules/6.12.0/source/Makefile:224: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/lacdcr5zi7w59f8xsq4cfi41mzgc6dcn-linux-6.12-dev/lib/modules/6.12.0/build'
       > make: *** [Makefile:25: modules] Error 2
       For full logs, run 'nix log /nix/store/54fn0xwsmspfx9r4swwgc8bm22bgazcv-digimend-13.drv'.
error: 1 dependencies of derivation '/nix/store/d35s175akmjqdq83z66xqp5xs1mk4fym-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hcn5166ricfm6grg3vv12gm22a2h1bjj-nixos-system-nixos-25.05.20241119.23e89b7.drv' failed to build
```
This seems to be caused by treating **incompatible-pointer-types** as an error instead of a warning during the build process.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`

## Notify maintainers

@gebner
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363873
