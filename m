From: "papanito" <papanito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tuxedo-keyboard-6.10.5-3.2.14.drv
Date: Sat, 24 Aug 2024 19:25:16 +0000
Message-ID: <337072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337072
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

If I enable `pkgs.linuxPackages_latest` , I get `tuxedo-keyboard-6.10.5-3.2.14.drv' failed with exit code 2`.

Worked fine with ` pkgs.linuxPackages_6_9`.

[tuxedo-keyboard](https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fos-specific%2Flinux%2Ftuxedo-keyboard%2Fdefault.nix)

### Build log
```
error: builder for '/nix/store/mhglpxhcc7w4j1g2pah4axxd98c65mz7-tuxedo-keyboard-6.10.5-3.2.14.drv' failed with exit code 2;
       last 25 log lines:
       >       |      ^~~~~~~~~~~~~~~~~
       > /build/source/./src/clevo_acpi.c:189:10: error: 'struct acpi_driver' has no member named 'owner'
       >   189 |         .owner = THIS_MODULE,
       >       |          ^~~~~
       > In file included from /nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source/include/linux/printk.h:6,
       >                  from /nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source/include/linux/kernel.h:31,
       >                  from /build/source/./src/clevo_acpi.c:20:
       > /nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source/include/linux/init.h:180:21: error: initialization of 'const struct acpi_device_id *' from incompatible pointer type 'struct module *' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >   180 | #define THIS_MODULE (&__this_module)
       >       |                     ^
       > /build/source/./src/clevo_acpi.c:189:18: note: in expansion of macro 'THIS_MODULE'
       >   189 |         .owner = THIS_MODULE,
       >       |                  ^~~~~~~~~~~
       > /nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source/include/linux/init.h:180:21: note: (near initialization for 'clevo_acpi_driver.ids')
       >   180 | #define THIS_MODULE (&__this_module)
       >       |                     ^
       > /build/source/./src/clevo_acpi.c:189:18: note: in expansion of macro 'THIS_MODULE'
       >   189 |         .owner = THIS_MODULE,
       >       |                  ^~~~~~~~~~~
       > cc1: some warnings being treated as errors
       > make[3]: *** [/nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source/scripts/Makefile.build:244: /build/source/./src/clevo_acpi.o] Error 1
       > make[2]: *** [/nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source/Makefile:1934: /build/source] Error 2
       > make[1]: *** [/nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/source/Makefile:240: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/3250aqigq71xg3jl7j7f9x7w8nfy2vmi-linux-6.10.5-dev/lib/modules/6.10.5/build'
       > make: *** [Makefile:29: all] Error 2
       For full logs, run 'nix log /nix/store/mhglpxhcc7w4j1g2pah4axxd98c65mz7-tuxedo-keyboard-6.10.5-3.2.14.drv'.
error: 1 dependencies of derivation '/nix/store/1x1lmr70msyd70cs44sqd2h38hnmfhjl-linux-6.10.5-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q9mxk49fg6x017inmxda1v0m0k28yd1i-nixos-system-clawfinger-24.05.20240822.797f7dc.drv' failed to build
```
### Additional context

I suspect this has to be changed to gitlab, since hithub repo is not maintained anymore:
`src = fetchFromGitHub {`

Seems gitlab contains a fix already: https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/commit/f8ed07d5baef2a0182e1067b8f0528b6a94770ed

### Notify maintainers

@blanky0230

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.75 MiB download, 10.20 MiB unpacked):
  /nix/store/j4aja22d2ngbpmi4vdpdd2dvp1hm7dvr-file-5.45
  /nix/store/pqjr4bpaykb34bp13m1gc5sin1gzb1a8-gnu-config-2024-01-01
  /nix/store/3hnf34qxi3h6c62dw95crgxdxvibasml-gnumake-4.4.1
  /nix/store/cy6j2yii4y9jlbqr10k190v0b3jdbwl3-patchelf-0.15.0
  /nix/store/dd7nxjnni7nzm0846fq5xrm89ais5lwz-stdenv-linux
  /nix/store/l4sqcq84ibmissf3427f34mjlzx28h20-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/pqjr4bpaykb34bp13m1gc5sin1gzb1a8-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/cy6j2yii4y9jlbqr10k190v0b3jdbwl3-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/j4aja22d2ngbpmi4vdpdd2dvp1hm7dvr-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/3hnf34qxi3h6c62dw95crgxdxvibasml-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/l4sqcq84ibmissf3427f34mjlzx28h20-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/dd7nxjnni7nzm0846fq5xrm89ais5lwz-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.12, NixOS, 24.05 (Uakari), 24.05.20240801.0540572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(papanito): `"home-manager-23.05.tar.gz"`
 - channels(root): `"agenix, nixos"`
 - nixpkgs: `/nix/store/0ma1jl6szmcx4pr9vsczrn7vw7f85b08-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337072
