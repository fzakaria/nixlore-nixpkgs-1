From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xone
Date: Wed, 13 Mar 2024 20:57:09 +0000
Message-ID: <295708.c1995786961@nixpkgs.nixlore.dev>
In-Reply-To: <295708@nixpkgs.nixlore.dev>
References: <295708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295708#issuecomment-1995786961
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to build either, but my error looks diffrent:
```
building the system configuration...
error: builder for '/nix/store/qwxaapzybz6zc2sac33p87rkhdl1anws-xone-0.3.drv' failed with exit code 2;
       last 10 log lines:
       >       |          ^~~~~~~
       > /build/source/transport/dongle.c:970:36: error: initialization of 'const struct attribute_group **' from incompatible pointer type 'void (*)(struct device *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >   970 |         .drvwrap.driver.shutdown = xone_dongle_shutdown,
       >       |                                    ^~~~~~~~~~~~~~~~~~~~
       > /build/source/transport/dongle.c:970:36: note: (near initialization for 'xone_dongle_driver.dev_groups')
       > cc1: some warnings being treated as errors
       > make[2]: *** [/nix/store/46l0ym1wzfffmslhni6awbkd3wy13vrp-linux-6.8-dev/lib/modules/6.8.0/source/scripts/Makefile.build:243: /build/source/transport/dongle.o] Error 1
       > make[1]: *** [/nix/store/46l0ym1wzfffmslhni6awbkd3wy13vrp-linux-6.8-dev/lib/modules/6.8.0/source/Makefile:1921: /build/source] Error 2
       > make: *** [/nix/store/46l0ym1wzfffmslhni6awbkd3wy13vrp-linux-6.8-dev/lib/modules/6.8.0/source/Makefile:240: __sub-make] Error 2
       > make: Leaving directory '/nix/store/46l0ym1wzfffmslhni6awbkd3wy13vrp-linux-6.8-dev/lib/modules/6.8.0/build'
       For full logs, run 'nix log /nix/store/qwxaapzybz6zc2sac33p87rkhdl1anws-xone-0.3.drv'.
error: 1 dependencies of derivation '/nix/store/g60dgqvqygwq194nz7c4fkyfwfs3mqm9-kernel-modules.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-nvidia-x11-550.54.14-6.8.drv-0/NVIDIA-Linux-x86_64-550.54.14/kernel': Directory not empty
error: 1 dependencies of derivation '/nix/store/hk18ylzhlpbcpbrgkgnw4kahwcj201ak-linux-6.8-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1f5lchdxfvjlcyg3l0mvn9qbxfz11i5z-nixos-system-Ni-24.05.20240312.0ad13a6.drv' failed to build

``` 
```bash
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9, NixOS, 24.05 (Uakari), 24.05.20240309.3030f18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/nra828scc8qs92b9pxra5csqzffb6hpl-source`
```
