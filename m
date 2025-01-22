From: "rcambrj" <rcambrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_rpi3.kernel
Date: Wed, 22 Jan 2025 21:25:47 +0000
Message-ID: <375937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375937
X-GitHub-Login: rcambrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=198963bf63bb217160d5f42993a4fcefc2d4699e";
  };

  outputs = { nixpkgs, ... }: let
    pkgs = import nixpkgs { system = "aarch64-linux"; };
  in {
    nixosConfigurations.foo = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      modules = [{
        boot.kernelPackages = pkgs.linuxKernel.packages.linux_rpi3;
      }];
    };
  };
}
```

then

```
nix build  '.#nixosConfigurations.foo.config.system.build.kernel'
```

### Can Hydra reproduce this build failure?

I'm not sure whether Hydra builds this. I assume it does, but I'm unsure how to find the result.

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/sfnjcmjwnykpyxxb961yg1r9q9x32h0p-linux-config-6.6.51-stable_20241008.drv' failed with exit code 255;
       last 25 log lines:
       > error: unused option: MOUSE_ELAN_I2C_SMBUS
       > error: unused option: MOUSE_PS2_ELANTECH
       > error: unused option: MT798X_WMAC
       > error: unused option: NET_FC
       > error: unused option: NET_VENDOR_MEDIATEK
       > warning: unused option: PARAVIRT_SPINLOCKS
       > error: unused option: PCI_HOST_THUNDER_ECAM
       > error: unused option: PCI_P2PDMA
       > error: unused option: PCI_TEGRA
       > warning: unused option: PCI_XEN
       > warning: unused option: PERF_EVENTS_AMD_BRS
       > error: unused option: PINCTRL_AMD
       > error: unused option: PM_WAKELOCKS
       > error: unused option: RTW88_8822BE
       > error: unused option: RTW88_8822CE
       > error: unused option: SATA_MOBILE_LPM_POLICY
       > error: unused option: SCHED_CORE
       > error: unused option: SUN8I_DE2_CCU
       > error: unused option: USB_XHCI_TEGRA
       > warning: unused option: VBOXGUEST
       > warning: unused option: XEN_HAVE_PVMMU
       > warning: unused option: XEN_MCE_LOG
       > warning: unused option: XEN_PVH
       > warning: unused option: XEN_PVHVM
       > warning: unused option: XEN_SAVE_RESTORE
       For full logs, run 'nix log /nix/store/sfnjcmjwnykpyxxb961yg1r9q9x32h0p-linux-config-6.6.51-stable_20241008.drv'.
error: 1 dependencies of derivation '/nix/store/lam6bnp61f95va36zhpz4l948d0faq6d-linux-rpi-6.6.51-stable_20241008.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qv49qzf0xkxaql6y68scnammg3bw9m93-nixos-system-nixos-25.05.20250122.85aea8d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9hfx636j07zap18y7f2a5r73rvf406kp-nixos-disk-image.drv' failed to build
```

### Additional context

Ever since #369357 (_linuxHeaders: 6.12 -> 6.12.7_), `pkgs.linuxKernel.packages.linux_rpi3.kernel` (as selected by [nixos-hardware's rpi3 profile](https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/3/default.nix)) fails to build.

See the entire build log in [this github action run](https://github.com/rcambrj/nix-pi-loader/actions/runs/12907053674/job/35989696248).

### System metadata

Reproducible in a default github runner and:

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`
 ```

running linux-builder:

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`
 ```

### Notify maintainers

Who is maintainer for `linuxKernel.packages.linux_rpi3.kernel`?
Tagging people from #369357: @emilazy @r-ryantm 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/375937
