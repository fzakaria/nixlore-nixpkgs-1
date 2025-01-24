From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11-565.77-6.13
Date: Fri, 24 Jan 2025 08:07:31 +0000
Message-ID: <376331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376331
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

```
hardware.nvidia = {
      package = pkgs.linuxPackages_latest.nvidia_x11;
      modesetting.enable = true;
      powerManagement.enable = true;
      powerManagement.finegrained = false;
      open = false;
    };
```

```
kernelPackages = pkgs.linuxPackages_latest;
```

Related in unstable: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2608135601

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

No response

### Relevant log output

```console
error: builder for '/nix/store/0vjj1llfcgpliwbicvn0vkixqqa796ks-nvidia-x11-565.77-6.13.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  nvidia-drm/nv-kthread-q.o
       >   CC [M]  nvidia-drm/nv-pci-table.o
       >   CC [M]  nvidia-drm/nvidia-drm-gem-nvkms-memory.o
       >   CC [M]  nvidia-drm/nvidia-drm-gem-user-memory.o
       >   CC [M]  nvidia-drm/nvidia-drm-gem-dma-buf.o
       >   CC [M]  nvidia-drm/nvidia-drm-format.o
       >   CC [M]  nvidia-drm/nvidia-drm-os-interface.o
       >   CC [M]  nvidia-drm/nvidia-drm-linux.o
       >   CC [M]  nvidia-peermem/nvidia-peermem.o
       > ld -r -o nvidia/nv-interface.o nvidia/nv.o nvidia/nv-pci.o nvidia/nv-dmabuf.o nvidia/nv-nano-timer.o nvidia/nv-acpi.o nvidia/nv-cray.o nvidia/nv-dma.o nvidia/nv-i2c.o nvidia/nv-mmap.o nvidia/nv-p2p.o nvidia/nv-pat.o nvidia/nv-procfs.o nvidia/nv-usermap.o nvidia/nv-vm.o nvidia/nv-vtophys.o nvidia/os-interface.o nvidia/os-mlock.o nvidia/os-pci.o nvidia/os-registry.o nvidia/os-usermap.o nvidia/nv-modeset-interface.o nvidia/nv-pci-table.o nvidia/nv-kthread-q.o nvidia/nv-memdbg.o nvidia/nv-ibmnpu.o nvidia/nv-report-err.o nvidia/nv-rsync.o nvidia/nv-msi.o nvidia/nv-caps.o nvidia/nv-caps-imex.o nvidia/nv-host1x.o nvidia/nv_uvm_interface.o nvidia/libspdm_aead.o nvidia/libspdm_ecc.o nvidia/libspdm_hkdf.o nvidia/libspdm_rand.o nvidia/libspdm_shash.o nvidia/libspdm_rsa.o nvidia/libspdm_aead_aes_gcm.o nvidia/libspdm_sha.o nvidia/libspdm_hmac_sha.o nvidia/libspdm_internal_crypt_lib.o nvidia/libspdm_hkdf_sha.o nvidia/libspdm_ec.o nvidia/libspdm_x509.o nvidia/libspdm_rsa_ext.o nvidia/nvlink_linux.o nvidia/nvlink_caps.o nvidia/linux_nvswitch.o nvidia/procfs_nvswitch.o nvidia/i2c_nvswitch.o
       > ld -r -o nvidia-modeset/nv-modeset-interface.o nvidia-modeset/nvidia-modeset-linux.o nvidia-modeset/nv-kthread-q.o
       >   LD [M]  nvidia.o
       >   LD [M]  nvidia-uvm.o
       >   LD [M]  nvidia-modeset.o
       > /nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: cannot find ./nvidia-modeset/nv-modeset-kernel.o: No such file or directory
       > make[4]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.build:387: nvidia-modeset.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > /nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: cannot find ./nvidia/nv-kernel.o: No such file or directory
       > make[4]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.build:387: nvidia.o] Error 1
       > make[3]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:1989: .] Error 2
       > make[2]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-565.77/kernel'
       > make[1]: *** [Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source'
       > make: *** [Makefile:115: modules] Error 2
       For full logs, run 'nix log /nix/store/0vjj1llfcgpliwbicvn0vkixqqa796ks-nvidia-x11-565.77-6.13.drv'.
error: 1 dependencies of derivation '/nix/store/7dgc60jyf2mk9ajas4v80qsbnl4lxilk-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hjz0vx002q6dxphv6yywikcrnbdbmdxf-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vbvlsfmxv5fi2f4ycjlnswnvdv97dyd5-linux-6.13-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g7l6wfiwvbi1kr6wyhdzn10g2gkg6s2j-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qw1b7qw5kwvm02zajx591qp6zkapmp3p-nixos-system-tank0-24.11.20250122.47addd7.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 24.11 (Vicuna), 24.11.20250120.ae584d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/9fk956gyw6mjlrxbbnd4v7h93vig83jm-source`
```

### Notify maintainers

@Kiskae @edwtjo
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
GitHub: https://github.com/NixOS/nixpkgs/issues/376331
