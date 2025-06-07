From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: virtualbox-modules
Date: Sat, 07 Jun 2025 12:06:17 +0000
Message-ID: <414725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414725
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build nixos with `virtualisation.virtualbox.guest.enable = true;` and `linux_latest` (6.15.1) as the kernel

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/5kamk8klwdiha5b43gd6xzmh1z7vdnbi-virtualbox-modules-7.1.8-6.15.1.drv' failed with exit code 2;
       last 25 log lines:
       > make[5]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/scripts/Makefile.build:203: SUPLibAll.o] Error 1
       > make[5]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/scripts/Makefile.build:203: common/string/strformatrt.o] Error 1
       > combined-agnostic1.c:38:10: fatal error: internal/iprt.h: No such file or directory
       >    38 | #include "internal/iprt.h"
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[5]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/scripts/Makefile.build:203: combined-agnostic1.o] Error 1
       > combined-agnostic2.c:38:10: fatal error: internal/iprt.h: No such file or directory
       >    38 | #include "internal/iprt.h"
       >       |          ^~~~~~~~~~~~~~~~~
       > compilation terminated.
       > combined-os-specific.c:38:10: fatal error: the-linux-kernel.h: No such file or directory
       >    38 | #include "the-linux-kernel.h"
       >       |          ^~~~~~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[5]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/scripts/Makefile.build:203: combined-agnostic2.o] Error 1
       > make[5]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/scripts/Makefile.build:203: combined-os-specific.o] Error 1
       > make[4]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:2003: .] Error 2
       > make[3]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/virtualbox-7.1.8-modsrc/vboxdrv'
       > make[2]: *** [/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/iivvm6wf6qxvb6l6xlcip4g4b8q7152d-linux-6.15.1-dev/lib/modules/6.15.1/build'
       > make[1]: *** [/build/virtualbox-7.1.8-modsrc/vboxdrv/Makefile-footer.gmk:145: vboxdrv] Error 2
       > make[1]: Leaving directory '/build/virtualbox-7.1.8-modsrc/vboxdrv'
       > make: *** [Makefile:78: vboxdrv] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/s4vyqymixjbkxf6ndd9jzk7s4h6kc94n-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/rjfwcv6fkrka322pmbf7mj277yqf46yb-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/mp2qhfjrpkw3qsrbbgcam6cd9kysab5s-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/s4vyqymixjbkxf6ndd9jzk7s4h6kc94n-plasma-workspace-6.3.5/etc/xdg/nix/nix.conf:/nix/store/rjfwcv6fkrka322pmbf7mj277yqf46yb-kglobalacceld-6.3.5/etc/xdg/nix/nix.conf:/nix/store/mp2qhfjrpkw3qsrbbgcam6cd9kysab5s-baloo-6.14.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2yhm6z5d2xvrz0w57lbfbllnvhws427l-lix-2.93.0/share`
 - nixpkgs: `/nix/store/khwrmv3vkmc60ig18h90rf0iadis95na-source`


### Notify maintainers

@svanderburg @FriedrichAltheide @blitz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414725
