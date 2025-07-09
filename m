From: "antholeole" <antholeole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtl88x2bu fails to build under kernel v6.15 (latest)
Date: Wed, 09 Jul 2025 05:39:04 +0000
Message-ID: <423705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423705
X-GitHub-Login: antholeole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

there are build failures related to missing headers. in general, it seems like the source being pulled in currently is no longer updated.

I was able to get an [updated source working](https://github.com/antholeole/nixconfig/commit/07b81b8228392ea64aeaa8562c09c7dd5469f15c#diff-144b9ae93e238acf3174a7b04c5fc26c615dd9649e039df1b864f837a8c84f6bR15-R24)

direct link to the source: https://github.com/RinCat/RTL88x2BU-Linux-Driver/

I'll leave this here for now and I'll get around to submitting a pull soon. this package is pretty unused and doesn't seem to have been updated in a while.

### Build Failures
```
error: builder for '/nix/store/lqabfcq6cgrm7y3apabsf02p91v4701w-rtl88x2bu-6.15.3-unstable-2024-06-09.drv' failed with exit code 2;
       last 25 log lines:
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/scripts/Makefile.build:203: core/rtw_wlan_util.o] Error 1
       > make[4]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/scripts/Makefile.build:203: core/rtw_vht.o] Error 1
       > core/rtw_pwrctrl.c:17:10: fatal error: drv_types.h: No such file or directory
       >    17 | #include <drv_types.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/scripts/Makefile.build:203: core/rtw_pwrctrl.o] Error 1
       > core/rtw_rf.c:17:10: fatal error: drv_types.h: No such file or directory
       >    17 | #include <drv_types.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > core/rtw_chplan.c:17:10: fatal error: drv_types.h: No such file or directory
       >    17 | #include <drv_types.h>
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/scripts/Makefile.build:203: core/rtw_rf.o] Error 1
       > make[4]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/scripts/Makefile.build:203: core/rtw_chplan.o] Error 1
       > make[3]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:2003: .] Error 2
       > make[2]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/source/Makefile:248: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/n32dknw7cdi01yaa4hbxcz3xfw0wh1ri-linux-6.15.3-dev/lib/modules/6.15.3/build'
       > make: *** [Makefile:2527: modules] Error 2
       For full logs, run:
         nix log /nix/store/lqabfcq6cgrm7y3apabsf02p91v4701w-rtl88x2bu-6.15.3-unstable-2024-06-09.drv

```
### Steps to reproduce

attempt to use config.boot.kernelPackages.rtl88x2bu with `linuxPackages_lastest`, observe build failures.

### Expected behaviour

builds and kernel mod is added

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.05 (Warbler), 25.05.20250620.b2485d5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/qvzh8safmlwl7akk3ffgx1mjw8hs2w76-source`
```
### Notify maintainers

@otavio

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423705
