From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Wed, 22 Jan 2025 12:33:21 +0000
Message-ID: <375730.c2607130238@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2607130238
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed in 24.11-stable. Its a NVIDIA module build, not kernel.

```
error: builder for '/nix/store/0vjj1llfcgpliwbicvn0vkixqqa796ks-nvidia-x11-565.77-6.13.drv' failed with exit code 2;
       last 25 log lines:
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
       >   LD [M]  nvidia-modeset.o
       > /nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: cannot find ./nvidia-modeset/nv-modeset-kernel.o: No such file or directory
       > /nix/store/vk4mlknqk9yjbqa68a7rvpfxfdw3rad7-binutils-2.43.1/bin/ld: cannot find ./nvidia/nv-kernel.o: No such file or directory
       > make[4]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.build:387: nvidia-modeset.o] Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/scripts/Makefile.build:387: nvidia.o] Error 1
       > make[3]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:1989: .] Error 2
       > make[2]: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make[2]: Leaving directory '/build/NVIDIA-Linux-x86_64-565.77/kernel'
       > make[1]: *** [Makefile:251: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source'
       > make: *** [Makefile:115: modules] Error 2
       For full logs, run 'nix log /nix/store/0vjj1llfcgpliwbicvn0vkixqqa796ks-nvidia-x11-565.77-6.13.drv'.
```
