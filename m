From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vmware-modules-workstation: Doesn't build on Zen kernel
Date: Mon, 23 Jun 2025 00:42:52 +0000
Message-ID: <419131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419131
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

vmware-modules-workstation does not build on zen kernels. This is due to the Zen kernel being 6.15 which has a breaking change vmware does not yet support.

There is no Zen kernel for 6.14 to allow using Zen and VMware which is a problem for me as it basically blocks me from updating my flake.

### Steps to reproduce
test.nix
let
    pkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-25.05.tar.gz") {};
in
(import <nixpkgs/nixos> {
  configuration = {
      nixpkgs.config.allowUnfree = true;
    system.stateVersion = "25.05";
    virtualisation.vmware.host.enable = true;
    boot.kernelPackages = pkgs.linuxPackages_zen;

    # Minimal boilerplate to make the config valid
    fileSystems."/" = {
      device = "fake";
      fsType = "ext4";
    };
    boot.loader.grub.devices = [ "nodev" ];
  };
}).config.system.build.toplevel

nix-build test.nix

### Expected behaviour

System should build

### Screenshots

_No response_

### Relevant log output
```console
error: builder for '/nix/store/hgav5kj0a8zcwv9brgh7f9xcdldzjsxz-vmware-modules-workstation-17.6.3-6.15.2.drv' failed with exit code 2;
       last 25 log lines:
       > make: *** [Makefile:21: vmmon-only] Error 2
       > make: *** Waiting for unfinished jobs....
       >   CC [M]  driver.o
       >   CC [M]  hub.o
       >   CC [M]  userif.o
       >   CC [M]  netif.o
       >   CC [M]  bridge.o
       >   CC [M]  procfs.o
       >   CC [M]  smac_compat.o
       >   CC [M]  smac.o
       >   CC [M]  vnetEvent.o
       >   CC [M]  vnetUserListener.o
       >   LD [M]  vmnet.o
       > vmnet.o: warning: objtool: VNetCsumAndCopyToUser+0x4d: call to csum_partial_copy_nocheck() with UACCESS enabled
       > vmnet.o: error: objtool: init_module(): Magic init_module() function name is deprecated, use module_init(fn) instead
       > make[5]: *** [/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/source/scripts/Makefile.build:408: vmnet.o] Error 255
       > make[5]: *** Deleting file 'vmnet.o'
       > make[4]: *** [/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/source/Makefile:2001: .] Error 2
       > make[3]: *** [/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/vmnet-only'
       > make[2]: *** [/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/source/Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/xicmayjf4b1slgl2633385s95a6x36m2-linux-zen-6.15.2-dev/lib/modules/6.15.2-zen1/build'
       > make[1]: *** [Makefile:117: vmnet.ko] Error 2
       > make[1]: Leaving directory '/build/source/vmnet-only'
       > make: *** [Makefile:21: vmnet-only] Error 2
       For full logs, run 'nix log /nix/store/hgav5kj0a8zcwv9brgh7f9xcdldzjsxz-vmware-modules-workstation-17.6.3-6.15.2.drv'.
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/4526ywn6bdcp8fi4b5fzq6311sgh0y0q-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9-zen1, NixOS, 25.05 (Warbler), 25.05.20250613.5f4f306`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, i686-windows, x86_64-windows
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tarinaky/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tarinaky/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/tarinaky/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tarinaky/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tarinaky/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/wb91j9c6gm6fqn30jxc4jf2nfs4mb4s8-lix-2.91.1/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/4526ywn6bdcp8fi4b5fzq6311sgh0y0q-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419131
