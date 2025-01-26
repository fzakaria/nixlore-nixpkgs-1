From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_latest.nvidiaPackages.{stable,latest,beta}: fix build
Date: Sun, 26 Jan 2025 01:13:12 +0000
Message-ID: <375838.c2614160379@nixpkgs.nixlore.dev>
In-Reply-To: <375838@nixpkgs.nixlore.dev>
References: <375838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375838#issuecomment-2614160379
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It persists nixos-24.11

```
  hardware.nvidia = {
      package = pkgs.linuxPackages_6_13.nvidia_x11;
  }

  boot = {

    kernelPackages = pkgs.linuxPackages_6_13;
  }
```

Output
```
error: builder for '/nix/store/0vjj1llfcgpliwbicvn0vkixqqa796ks-nvidia-x11-565.77-6.13.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  nvidia-drm/nvidia-drm-fb.o
       >   CC [M]  nvidia-drm/nvidia-drm-modeset.o
       >   CC [M]  nvidia-drm/nvidia-drm-fence.o
       >   CC [M]  nvidia-drm/nvidia-drm-helper.o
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
       > /nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: cannot find ./nvidia/nv-kernel.o: No such file or directory
       > make[4]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.build:387: nvidia.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:1989: .] Error 2
       > make[2]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-565.77/kernel'
       > make[1]: *** [Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source'
       > make: *** [Makefile:115: modules] Error 2
       For full logs, run 'nix log /nix/store/0vjj1llfcgpliwbicvn0vkixqqa796ks-nvidia-x11-565.77-6.13.drv'.
error: 1 dependencies of derivation '/nix/store/4m7qmq6acyvc8nfkm40b3asfjj9r602f-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hjz0vx002q6dxphv6yywikcrnbdbmdxf-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1iaxn3wj39fcjzv379w3k9yhw03zqwng-linux-6.13-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8p2rn6sqraw476kvq2lidsyrk418cws0-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/agdgii3wjxfmb0qxx98syfl9y2bp766b-nixos-system-tank0-24.11.20250123.035f8c0.drv' failed to build
```
