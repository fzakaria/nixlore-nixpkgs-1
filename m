From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Boot failure after 0dfe2e9
Date: Sun, 28 Jan 2024 03:49:06 +0000
Message-ID: <284403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284403
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is still issue if I build from master

https://github.com/NixOS/nixpkgs/commit/0dfe2e933f4418afdff7e69d1782b1aa86ca8b95#commitcomment-137937208

@NickCao @fpletz

This commit breaks the booting into graphical.target (by removing firmware?)
```
Version 3262 -> 3263:
  initrd-linux: +1696.9 KiB
  linux: +6375.9 KiB
  nixos-system-nixos: 24.05.20240126.0dfe2e9 → 24.05.20240126.f5dced0

Version 3263 -> 3264:
  initrd-linux: -1696.9 KiB
  linux: -6375.9 KiB
  nixos-system-nixos: 24.05.20240126.f5dced0 → 24.05.20240126.0dfe2e9

```
```
янв 28 04:01:12 localhost kernel: amdgpu: ATOM BIOS: 113-4481LHS-UC2
янв 28 04:01:12 localhost kernel: amdgpu 0000:03:00.0: Direct firmware load for amdgpu/psp_13_0_7_ta.bin failed with error -2
янв 28 04:01:12 localhost kernel: [drm:amdgpu_device_init [amdgpu]] *ERROR* early_init of IP block <psp> failed -19
янв 28 04:01:12 localhost kernel: amdgpu 0000:03:00.0: amdgpu: CP RS64 enable
янв 28 04:01:12 localhost kernel: amdgpu 0000:03:00.0: Direct firmware load for amdgpu/vcn_4_0_4.bin failed with error -2
янв 28 04:01:12 localhost kernel: [drm:amdgpu_device_init [amdgpu]] *ERROR* early_init of IP block <vcn_v4_0> failed -19
янв 28 04:01:12 localhost kernel: amdgpu 0000:03:00.0: [drm:jpeg_v4_0_early_init [amdgpu]] JPEG decode is enabled in VM mode
янв 28 04:01:12 localhost kernel: amdgpu 0000:03:00.0: amdgpu: Fatal error during GPU init
янв 28 04:01:12 localhost kernel: amdgpu 0000:03:00.0: amdgpu: amdgpu: finishing device.
янв 28 04:01:12 localhost kernel: amdgpu 0000:13:00.0: enabling device (0006 -> 0007)
янв 28 04:01:12 localhost kernel: amdgpu 0000:13:00.0: amdgpu: Fetched VBIOS from VFCT
янв 28 04:01:12 localhost kernel: amdgpu: ATOM BIOS: 102-RAPHAEL-008
янв 28 04:01:12 localhost kernel: amdgpu 0000:13:00.0: Direct firmware load for amdgpu/gc_10_3_6_mec2.bin failed with error -2
янв 28 04:01:12 localhost kernel: RIP: 0010:amdgpu_gfx_cp_init_microcode+0x22e/0x260 [amdgpu]
янв 28 04:01:12 localhost kernel:  ? amdgpu_gfx_cp_init_microcode+0x22e/0x260 [amdgpu]
янв 28 04:01:12 localhost kernel:  gfx_v10_0_early_init+0x75f/0x8e0 [amdgpu]
янв 28 04:01:12 localhost kernel:  amdgpu_device_init+0xd79/0x24a0 [amdgpu]
янв 28 04:01:12 localhost kernel:  amdgpu_driver_load_kms+0x19/0x190 [amdgpu]
янв 28 04:01:12 localhost kernel:  amdgpu_pci_probe+0x165/0x4d0 [amdgpu]
янв 28 04:01:12 localhost kernel:  ? __pfx_amdgpu_init+0x10/0x10 [amdgpu]
янв 28 04:01:12 localhost kernel: Modules linked in: jbd2 amdgpu(+) xhci_hcd ahci libahci libata nvme usbcore nvme_core scsi_mod crc32c_intel t10_pi usb_common scsi_common tpm_crb crc64_rocksoft crc64 crc_t10dif crct10dif_generic crct10dif_pclmul crct10dif_common rtc_cmos tpm_tis tpm_tis_core i2c_algo_bit drm_ttm_helper ttm agpgart video wmi drm_exec drm_suballoc_helper amdxcp drm_buddy gpu_sched drm_display_helper drm_kms_helper drm backlight firmware_class tpm rng_core autofs4
янв 28 04:01:12 localhost kernel: RIP: 0010:amdgpu_gfx_cp_init_microcode+0x22e/0x260 [amdgpu]

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284403
