From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xpadneo
Date: Wed, 18 Dec 2024 07:29:48 +0000
Message-ID: <366090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366090
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build xpadneo via `sudo nixos-rebuild switch`
this is in `configuration.nix`
`  hardware.xpadneo.enable = true;`

## Build log
```shell
building '/nix/store/5aky9qyxywx1s4sw1m208n0sbmy0v2ad-xpadneo-0.9.6.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/05jj42j9d24b8shwl5dx99r98739z5wa-source
source root is /build/source/hid-xpadneo/src
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
build flags: SHELL=/nix/store/syl4snn859kpqvn9qh91kr7n9i4dws04-bash-5.2p32/bin/bash O=\$\(buildRoot\) CC=/nix/store/i53w7x986ifmgzvb8da6zkfms4xzmdrk-gcc-wrapper-13.2.0/bin/cc HOSTCC=/nix/store/i53w7x986ifmgzvb8da6zkfms4xzmdrk-gcc-wrapper-13.2.0/bin/cc HOSTLD=/nix/store/3zaigavb3ig42pb3rmg0cjr85d77aqwz-binutils-wrapper-2.41/bin/ld ARCH=x86_64 -C /nix/store/qn3z2kwm8wj4dfq4kwi77j6sxsbpvdw2-linux-6.12.1-dev/lib/modules/6.12.1/build M=\$\(sourceRoot\) VERSION=0.9.6 modules
make: Entering directory '/nix/store/qn3z2kwm8wj4dfq4kwi77j6sxsbpvdw2-linux-6.12.1-dev/lib/modules/6.12.1/build'
  CC [M]  /build/source/hid-xpadneo/src/hid-xpadneo.o
/build/source/hid-xpadneo/src/hid-xpadneo.c:1266:25: error: initialization of 'const __u8 * (*)(struct hid_device *, __u8 *, unsigned int *)' {aka 'const unsigned char * (*)(struct hid_device *, unsigned char *, unsigned int *)'} from incompatible pointer type 'u8 * (*)(struct hid_device *, u8 *, unsigned int *)' {aka 'unsigned char * (*)(struct hid_device *, unsigned char *, unsigned int *)'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
 1266 |         .report_fixup = xpadneo_report_fixup,
      |                         ^~~~~~~~~~~~~~~~~~~~
/build/source/hid-xpadneo/src/hid-xpadneo.c:1266:25: note: (near initialization for 'xpadneo_driver.report_fixup')
cc1: some warnings being treated as errors
make[2]: *** [/nix/store/qn3z2kwm8wj4dfq4kwi77j6sxsbpvdw2-linux-6.12.1-dev/lib/modules/6.12.1/source/scripts/Makefile.build:229: /build/source/hid-xpadneo/src/hid-xpadneo.o] Error 1
make[1]: *** [/nix/store/qn3z2kwm8wj4dfq4kwi77j6sxsbpvdw2-linux-6.12.1-dev/lib/modules/6.12.1/source/Makefile:1936: /build/source/hid-xpadneo/src] Error 2
make: *** [/nix/store/qn3z2kwm8wj4dfq4kwi77j6sxsbpvdw2-linux-6.12.1-dev/lib/modules/6.12.1/source/Makefile:224: __sub-make] Error 2
make: Leaving directory '/nix/store/qn3z2kwm8wj4dfq4kwi77j6sxsbpvdw2-linux-6.12.1-dev/lib/modules/6.12.1/build'
error: builder for '/nix/store/5aky9qyxywx1s4sw1m208n0sbmy0v2ad-xpadneo-0.9.6.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/1sn8q1qrfqhld22h1nr02b090my0nsck-linux-6.12.1-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/plk4irywvh4plglqd7fziyphrsigwnrp-nixos-system-nxbx-dsktp-24.05.6966.190c31a89e5e.drv' failed to build
```
## Additional context

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 24.05 (Uakari), 24.05.6668.e8c38b73aeb2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixpkgs, unstable"`
 - channels(adam): `"nixos-23.05-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@kira-bruneau
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366090
