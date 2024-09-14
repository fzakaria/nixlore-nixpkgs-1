From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [24.05] zfs.latestCompatibleLinuxPackages selects linux-libre; unable to load proprietary firmware
Date: Sat, 14 Sep 2024 15:53:52 +0000
Message-ID: <341867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341867
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using flakes to configure my nixos (24.05) hosts. Updating from commit f1bad50880bae73ff2d82fafc22010b4fc097a9c to e65aa8301ba4f0ab8cb98f944c14aa9da07394f8 caused me to boot with bad display.

It seems to be related to kernel change 6.6 -> 6.10: I see this in the boot log.
```
Sep 14 20:53:34.224280 host1 kernel: [drm] amdgpu kernel modesetting enabled.
Sep 14 20:53:34.231271 host1 kernel: amdgpu: Virtual CRAT table created for CPU
Sep 14 20:53:34.231310 host1 kernel: amdgpu: Topology: Add CPU node
Sep 14 20:53:34.231386 host1 kernel: amdgpu 0000:07:00.0: enabling device (0006 -> 0007)
Sep 14 20:53:34.231620 host1 kernel: [drm] initializing kernel modesetting (RENOIR 0x1002:0x1638 0x1043:0x8809 0xC8).
Sep 14 20:53:34.231650 host1 kernel: [drm] register mmio base: 0xFCB00000
Sep 14 20:53:34.231674 host1 kernel: [drm] register mmio size: 524288
Sep 14 20:53:34.234376 host1 kernel: [drm] add ip block number 0 <soc15_common>
Sep 14 20:53:34.234407 host1 kernel: [drm] add ip block number 1 <gmc_v9_0>
Sep 14 20:53:34.234442 host1 kernel: [drm] add ip block number 2 <vega10_ih>
Sep 14 20:53:34.234461 host1 kernel: [drm] add ip block number 3 <psp>
Sep 14 20:53:34.234479 host1 kernel: [drm] add ip block number 4 <smu>
Sep 14 20:53:34.234499 host1 kernel: [drm] add ip block number 5 <dm>
Sep 14 20:53:34.234542 host1 kernel: [drm] add ip block number 6 <gfx_v9_0>
Sep 14 20:53:34.234561 host1 kernel: [drm] add ip block number 7 <sdma_v4_0>
Sep 14 20:53:34.234580 host1 kernel: [drm] add ip block number 8 <vcn_v2_0>
Sep 14 20:53:34.234599 host1 kernel: [drm] add ip block number 9 <jpeg_v2_0>
Sep 14 20:53:34.234624 host1 kernel: amdgpu 0000:07:00.0: amdgpu: Fetched VBIOS from VFCT
Sep 14 20:53:34.234825 host1 kernel: amdgpu: ATOM BIOS: 113-CEZANNE-018
Sep 14 20:53:34.234848 host1 kernel: 0000:07:00.0: Missing Free firmware (non-Free firmware loading is disabled)
Sep 14 20:53:34.234867 host1 kernel: [drm:amdgpu_device_init [amdgpu]] *ERROR* early_init of IP block <psp> failed -19
Sep 14 20:53:34.235271 host1 kernel: 0000:07:00.0: Missing Free firmware (non-Free firmware loading is disabled)
Sep 14 20:53:34.236270 host1 kernel: [drm:amdgpu_device_init [amdgpu]] *ERROR* early_init of IP block <dm> failed -19
Sep 14 20:53:34.236316 host1 kernel: 0000:07:00.0: Missing Free firmware (non-Free firmware loading is disabled)
Sep 14 20:53:34.237267 host1 kernel: [drm:amdgpu_device_init [amdgpu]] *ERROR* early_init of IP block <gfx_v9_0> failed -19
Sep 14 20:53:34.237337 host1 kernel: 0000:07:00.0: Missing Free firmware (non-Free firmware loading is disabled)
Sep 14 20:53:34.238298 host1 kernel: [drm:amdgpu_device_init [amdgpu]] *ERROR* early_init of IP block <sdma_v4_0> failed -19
Sep 14 20:53:34.238323 host1 kernel: [drm] VCN decode is enabled in VM mode
Sep 14 20:53:34.238349 host1 kernel: [drm] VCN encode is enabled in VM mode
Sep 14 20:53:34.238371 host1 kernel: 0000:07:00.0: Missing Free firmware (non-Free firmware loading is disabled)
Sep 14 20:53:34.239268 host1 kernel: [drm:amdgpu_device_init [amdgpu]] *ERROR* early_init of IP block <vcn_v2_0> failed -19
Sep 14 20:53:34.239301 host1 kernel: [drm] JPEG decode is enabled in VM mode
Sep 14 20:53:34.239326 host1 kernel: amdgpu 0000:07:00.0: amdgpu: Fatal error during GPU init
Sep 14 20:53:34.239693 host1 kernel: amdgpu 0000:07:00.0: amdgpu: amdgpu: finishing device.

```
I have reverted this back, but I'm not sure if I need to change anything in my host config to fix this, or just wait for a kernel update.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341867
