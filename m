From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_5.virtualboxGuestAdditions
Date: Sun, 22 Oct 2023 22:03:27 +0000
Message-ID: <262815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262815
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```nix
{
  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs/a6207181cf6300566bc15f38cf8e4d4c7ce6bc90";
    };
  };
  outputs = {nixpkgs, ...}: {
    packages.x86_64-linux.default = nixpkgs.legacyPackages.x86_64-linux.linuxKernel.packages.linux_6_5.virtualboxGuestAdditions;
  };
}
```
Steps to reproduce the behavior:
1. nix build -L

### Build log
```
VirtualBox-GuestAdditions>   MODPOST /build/install/src/vboxguest-7.0.10/vboxsf/Module.symvers
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxsf/vboxsf.mod.o
VirtualBox-GuestAdditions>   LD [M]  /build/install/src/vboxguest-7.0.10/vboxsf/vboxsf.ko
VirtualBox-GuestAdditions>   BTF [M] /build/install/src/vboxguest-7.0.10/vboxsf/vboxsf.ko
VirtualBox-GuestAdditions> Skipping BTF generation for /build/install/src/vboxguest-7.0.10/vboxsf/vboxsf.ko due to unavailability of vmlinux
VirtualBox-GuestAdditions> make[2]: Leaving directory '/nix/store/wrzx3nx50w9j1vpgbwggvlwrhkc93gcl-linux-6.5.8-dev/lib/modules/6.5.8/build'
VirtualBox-GuestAdditions> make[1]: Leaving directory '/build/install/src/vboxguest-7.0.10/vboxsf'
VirtualBox-GuestAdditions> === Building 'vboxvideo' module ===
VirtualBox-GuestAdditions> make[1]: Entering directory '/build/install/src/vboxguest-7.0.10/vboxvideo'
VirtualBox-GuestAdditions> make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/wrzx3nx50w9j1vpgbwggvlwrhkc93gcl-linux-6.5.8-dev/lib/modules/6.5.8/build M=/build/install/src/vboxguest-7.0.10/vboxvideo SRCROOT=/build/install/src/vboxguest-7.0.10/vboxvideo -j24 modules
VirtualBox-GuestAdditions> make[2]: Entering directory '/nix/store/wrzx3nx50w9j1vpgbwggvlwrhkc93gcl-linux-6.5.8-dev/lib/modules/6.5.8/build'
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/hgsmi_base.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/modesetting.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_drv.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_fb.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_irq.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_main.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_mode.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_ttm.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/vbva_base.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_prime.o
VirtualBox-GuestAdditions>   CC [M]  /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_hgsmi.o
VirtualBox-GuestAdditions> /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_fb.c:195:24: error: 'drm_fb_helper_sys_fillrect' undeclared here (not in a function); did you mean 'drm_fb_helper_lastclose'?
VirtualBox-GuestAdditions>   195 |         .fb_fillrect = drm_fb_helper_sys_fillrect,
VirtualBox-GuestAdditions>       |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
VirtualBox-GuestAdditions>       |                        drm_fb_helper_lastclose
VirtualBox-GuestAdditions> /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_fb.c:196:24: error: 'drm_fb_helper_sys_copyarea' undeclared here (not in a function); did you mean 'drm_fb_helper_set_par'?
VirtualBox-GuestAdditions>   196 |         .fb_copyarea = drm_fb_helper_sys_copyarea,
VirtualBox-GuestAdditions>       |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~
VirtualBox-GuestAdditions>       |                        drm_fb_helper_set_par
VirtualBox-GuestAdditions> /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_fb.c:197:25: error: 'drm_fb_helper_sys_imageblit' undeclared here (not in a function)
VirtualBox-GuestAdditions>   197 |         .fb_imageblit = drm_fb_helper_sys_imageblit,
VirtualBox-GuestAdditions>       |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~
VirtualBox-GuestAdditions> make[4]: *** [/nix/store/wrzx3nx50w9j1vpgbwggvlwrhkc93gcl-linux-6.5.8-dev/lib/modules/6.5.8/source/scripts/Makefile.build:243: /build/install/src/vboxguest-7.0.10/vboxvideo/vbox_fb.o] Error 1
VirtualBox-GuestAdditions> make[4]: *** Waiting for unfinished jobs....
VirtualBox-GuestAdditions> make[3]: *** [/nix/store/wrzx3nx50w9j1vpgbwggvlwrhkc93gcl-linux-6.5.8-dev/lib/modules/6.5.8/source/Makefile:2034: /build/install/src/vboxguest-7.0.10/vboxvideo] Error 2
VirtualBox-GuestAdditions> make[2]: *** [/nix/store/wrzx3nx50w9j1vpgbwggvlwrhkc93gcl-linux-6.5.8-dev/lib/modules/6.5.8/source/Makefile:234: __sub-make] Error 2
VirtualBox-GuestAdditions> make[2]: Leaving directory '/nix/store/wrzx3nx50w9j1vpgbwggvlwrhkc93gcl-linux-6.5.8-dev/lib/modules/6.5.8/build'
VirtualBox-GuestAdditions> make[1]: *** [/build/install/src/vboxguest-7.0.10/vboxvideo/Makefile-footer.gmk:133: vboxvideo] Error 2
VirtualBox-GuestAdditions> make[1]: Leaving directory '/build/install/src/vboxguest-7.0.10/vboxvideo'
VirtualBox-GuestAdditions> make: *** [Makefile:73: vboxvideo] Error 1

```
### Notify maintainers

@svanderburg

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/sergeiz/.nix-defexpr/channels/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262815
