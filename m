From: "Nanamiiiii" <Nanamiiiii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kernel: cannot control the modules load order
Date: Fri, 27 Jun 2025 03:45:59 +0000
Message-ID: <420419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420419
X-GitHub-Login: Nanamiiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

In #375975, `types.attrNamesToTrue` is introduced for `kernelModules`.
It is useful to control module loading state flexibly, but it breaks the module load order.

Before this type is introduced, `kernelModules` is simply a list of strings, and we can control the list order by `lib.mkOrder`.
However, `lib.mkOrder` cannot affect `types.attrNamesToTrue`, and the modules list is sorted by alphabetical order automatically.

In the stage-1-init and stage-2-init scripts, modules will be loaded in the order in which they appear in `kernelModules`.

This is a critical issue for workloads that require the strictly specified module loading order.
As a temporary solution, we can load only what is to be loaded first in the initrd (stage-1). But I don't think this is a radical solution.

We should make `attrNamesToTrue` orderable or introduce a new way to specify module load order, I think.


### Steps to reproduce

Specify modules in `boot.kernelModules` or `boot.initrd.kernelModules`.
It can be a single file or a separate file.

In my configuration, two separate files specify the nvidia modules and the vfio-related modules, respectively.

```nix
  boot = {
    initrd.kernelModules = [
      "nvidia"
      "nvidia_modeset"
      "nvidia_drm"
      "nvidia_uvm"
    ];
    kernelParams = [
      "nvidia_drm.modeset=1"
      "nvidia_drm.fbdev=1"
    ];
  };
```

```nix
  boot = {
    initrd.kernelModules = lib.mkBefore [
      "vfio_pci"
      "vfio_iommu_type1"
      "vfio"
    ];

    kernelParams = [
      "intel_iommu=on"
      "iommu=pt"
    ] ++ lib.optional (vfioIds != null) ("vfio_pci.ids=" + lib.concatStringsSep "," vfioIds);
  };
```

I checked with the `nix-options` command.
- Before `attrNamesToTrue` is introduced
```
❯ nixos-option --flake ".#nacho" boot.initrd.kernelModules
Value:
  [
    "vfio_pci"
    "vfio_iommu_type1"
    "vfio"
    "nvidia"
    "nvidia_modeset"
    "nvidia_drm"
    "nvidia_uvm"
    "btrfs"
    "dm_mod"
  ]

Default:
  [ ]

Type:
  list of string

Description:
  List of modules that are always loaded by the initrd.

Declared by:
  /nix/store/jmqlgzjha8m0sr1g3fgrmp5lzkkbgzp0-source/nixos/modules/system/boot/kernel.nix

Defined by:
  /nix/store/mghf151nih8xb0gxzjqsfksn3s0vnjcr-source/profiles/nacho
  /nix/store/mghf151nih8xb0gxzjqsfksn3s0vnjcr-source/profiles/nacho/hardware-configuration.nix
  /nix/store/mghf151nih8xb0gxzjqsfksn3s0vnjcr-source/nixos/settings/graphics/nvidia.nix
  /nix/store/jmqlgzjha8m0sr1g3fgrmp5lzkkbgzp0-source/nixos/modules/tasks/filesystems/btrfs.nix
  /nix/store/jmqlgzjha8m0sr1g3fgrmp5lzkkbgzp0-source/nixos/modules/system/boot/kernel.nix
  /nix/store/jmqlgzjha8m0sr1g3fgrmp5lzkkbgzp0-source/nixos/modules/services/hardware/amdgpu.nix
```

- After `attrNamesToTrue` is introduced
```
❯ nixos-option --flake ".#nacho" boot.initrd.kernelModules
Value:
  [
    "btrfs"
    "dm_mod"
    "nvidia"
    "nvidia_drm"
    "nvidia_modeset"
    "nvidia_uvm"
    "vfio"
    "vfio_iommu_type1"
    "vfio_pci"
  ]

Default:
  { }

Type:
  (attribute set of boolean) or (list of string) convertible to it

Description:
  Set of modules that are always loaded by the initrd.

  This can either be a list of modules, or an attrset. In an
  attrset, names that are set to `true` represent modules that will
  be included. Note that setting these names to `false` does not
  prevent the module from being loaded. For that, use
  {option}`boot.blacklistedKernelModules`.


Declared by:
  /nix/store/nh69hr39m1jffrv1q0q449qg4wd4aff4-source/nixos/modules/system/boot/kernel.nix

Defined by:
  /nix/store/nadzd7kir2ssyg8xqamisqg4l9xyhlpp-source/profiles/nacho
  /nix/store/nh69hr39m1jffrv1q0q449qg4wd4aff4-source/nixos/modules/tasks/filesystems/btrfs.nix
  /nix/store/nh69hr39m1jffrv1q0q449qg4wd4aff4-source/nixos/modules/system/boot/kernel.nix
  /nix/store/nh69hr39m1jffrv1q0q449qg4wd4aff4-source/nixos/modules/services/hardware/amdgpu.nix
  /nix/store/nadzd7kir2ssyg8xqamisqg4l9xyhlpp-source/nixos/settings/graphics/nvidia.nix
```

In my usage, the vfio modules must be loaded before the nvidia modules. I cannot blacklist the nvidia driver because I have two nvidia GPUs, one is for passthrough and the other is for normal usage.

### Expected behaviour

`kernelModules` is orderable

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250625.61c0f51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/nh69hr39m1jffrv1q0q449qg4wd4aff4-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420419
