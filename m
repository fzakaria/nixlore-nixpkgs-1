From: "LDprg" <LDprg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-open-6.7-545.29.02
Date: Fri, 12 Jan 2024 05:49:10 +0000
Message-ID: <280427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280427
X-GitHub-Login: LDprg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nvidia drivers with 6.7 (or latest) kernel

### Build log
```
building the system configuration...
error: builder for '/nix/store/kma3dfwzsbh29i9kp93q9ycv3xcw4kf7-nvidia-open-6.7-545.29.02.drv' failed with exit code 2;
       last 10 log lines:
       > make[5]: *** [/nix/store/2nhgfn6zi4nwp12lnklxmrpqaqvk3pqj-linux-6.7-dev/lib/modules/6.7.0/source/scripts/Makefile.build:243: /build/source/kernel-open/nvidia/libspdm_shash.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/2nhgfn6zi4nwp12lnklxmrpqaqvk3pqj-linux-6.7-dev/lib/modules/6.7.0/source/Makefile:1911: /build/source/kernel-open] Error 2
       > make[3]: *** [/nix/store/2nhgfn6zi4nwp12lnklxmrpqaqvk3pqj-linux-6.7-dev/lib/modules/6.7.0/source/Makefile:234: __sub-make] Error 2
       > make[3]: Leaving directory '/nix/store/2nhgfn6zi4nwp12lnklxmrpqaqvk3pqj-linux-6.7-dev/lib/modules/6.7.0/build'
       > make[2]: *** [Makefile:234: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/2nhgfn6zi4nwp12lnklxmrpqaqvk3pqj-linux-6.7-dev/lib/modules/6.7.0/source'
       > make[1]: *** [Makefile:82: modules] Error 2
       > make[1]: Leaving directory '/build/source/kernel-open'
       > make: *** [Makefile:59: modules] Error 2
       For full logs, run 'nix log /nix/store/kma3dfwzsbh29i9kp93q9ycv3xcw4kf7-nvidia-open-6.7-545.29.02.drv'.
error: 1 dependencies of derivation '/nix/store/k7cwplr0s4sdf7xj9x31zjwcm3imr4sh-kernel-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2ajhalk75nnr1kfxms7hq5prdzb3gba9-linux-6.7-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fs57hbrvkc8bg376x72mbyp8g6ladlhi-nixos-system-LD-Laptop-23.11.20240110.3dc440f.drv' failed to build
```
This section of the log might also be interresting:
```
/build/source/kernel-open/nvidia/libspdm_shash.c: In function 'lkca_hmac_duplicate':
/build/source/kernel-open/nvidia/libspdm_shash.c:90:26: error: implicit declaration of function 'crypto_tfm_ctx_aligned'; did you mean 'crypto_tfm_ctx_align'? [-Werror=implicit>
   90 |         char *src_ipad = crypto_tfm_ctx_aligned(&src_tfm->base);
      |                          ^~~~~~~~~~~~~~~~~~~~~~
      |                          crypto_tfm_ctx_align
/build/source/kernel-open/nvidia/libspdm_shash.c:90:26: warning: initialization of 'char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
/build/source/kernel-open/nvidia/libspdm_shash.c:91:26: warning: initialization of 'char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
   91 |         char *dst_ipad = crypto_tfm_ctx_aligned(&dst_tfm->base);
      |                          ^~~~~~~~~~~~~~~~~~~~~~
```
### Additional context

I tried building my config with latest nvidia drivers and the new 6.7 kernel and the build fails. The error is about a missing function, it seems like it got renamed.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.10, NixOS, 23.11 (Tapir), 23.11.20240110.3dc440f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/80v3x99d9cl7h9fbhqrpajwg4vjyxg6y-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280427
