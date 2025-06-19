From: "papanito" <papanito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_15.evdi
Date: Thu, 19 Jun 2025 05:50:29 +0000
Message-ID: <418072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418072
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

Define 
```
 boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    initrd = {
      # The set of kernel modules in the initial ramdisk used during the boot process.
      availableKernelModules = [
        "xhci_pci"
        "thunderbolt"
        "nvme"
        "usb_storage"
        "usbhid"
        "sd_mod"
      ];
      # List of modules that are always loaded by the initrd.
      kernelModules = [
        "evdi"
      ];
    };
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };
```

Run ` sudo nixos-rebuild switch" and get

```
modprobe: FATAL: Module evdi not found in directory 
```

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
sudo nixos-rebuild switch --flake '.#' --upgrade   
unpacking 2 channels...
building the system configuration...
warning: Git tree '/home/papanito/Workspaces/papanito/nixos-configuration' is dirty
error: builder for '/nix/store/2nw2cn47yrdk13k1knf3mv6rzihlxvhs-linux-6.15.2-modules-shrunk.drv' failed with exit code 1;
       last 25 log lines:
       > root module: hid_microsoft
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/input/ff-memless.ko.xz
       >   dependency already copied: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/hid/hid.ko.xz
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/hid/hid-microsoft.ko.xz
       > root module: hid_cherry
       >   dependency already copied: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/hid/hid.ko.xz
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/hid/hid-cherry.ko.xz
       > root module: hid_corsair
       >   dependency already copied: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/leds/led-class.ko.xz
       >   dependency already copied: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/hid/hid.ko.xz
       >   dependency already copied: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/hid/usbhid/usbhid.ko.xz
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/hid/hid-corsair.ko.xz
       > root module: pcips2
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/input/serio/serio.ko.xz
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/input/serio/pcips2.ko.xz
       > root module: atkbd
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/input/vivaldi-fmap.ko.xz
       >   dependency already copied: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/input/serio/serio.ko.xz
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/input/serio/libps2.ko.xz
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/input/keyboard/atkbd.ko.xz
       > root module: i8042
       >   dependency already copied: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/input/serio/serio.ko.xz
       >   copying dependency: /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2/kernel/drivers/input/serio/i8042.ko.xz
       > root module: evdi
       > modprobe: FATAL: Module evdi not found in directory /nix/store/5f7h4b6lmqar2kvxnzniyjkvcyl7c1sp-linux-6.15.2-modules/lib/modules/6.15.2
       For full logs, run:
         nix log /nix/store/2nw2cn47yrdk13k1knf3mv6rzihlxvhs-linux-6.15.2-modules-shrunk.drv
error: 1 dependencies of derivation '/nix/store/73g95cqvmdf1jw37nl1qa9bph84wk47b-initrd-linux-6.15.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/906vxgjc8xfs6px1ya6fq2ngpwjnkrcq-nixos-system-clawfinger-25.11.20250617.9e83b64.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.1, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"agenix, nixos"`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`


### Notify maintainers


@drupol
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
GitHub: https://github.com/NixOS/nixpkgs/issues/418072
