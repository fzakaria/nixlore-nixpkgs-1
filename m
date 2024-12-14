From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos 24.11 hardware.nvidia.prime.amdgpuBusId's type only allows pci bus id's that would be decimal not hexadecimal
Date: Sat, 14 Dec 2024 20:23:04 +0000
Message-ID: <365241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365241
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

So trying to enable nvidia prime offloading so I can let the window manager and system ram take up most of the slack fails.

Abbreviated snippet
```
  hardware = {
    #TODO get this hybrid gpu setup to work
    nvidia = {
      prime = {
        amdgpuBusId = "PCI:6b:0:0";
        nvidiaBusId = "PCI:1:0:0";
        offload = {
          enable = true;
          enableOffloadCmd = true;
        };
      };
```
But that regex is missing hexadecimal characters presumably as there really isn't another way to point to this radeon on board gpu:
```sh
$ lspci -nn | grep -i vga                                                                                                                        masterNM ~/src/pub/github.com/mitchty/nix rtx
01:00.0 VGA compatible controller [0300]: NVIDIA Corporation AD102 [GeForce RTX 4090] [10de:2684] (rev a1)
6b:00.0 VGA compatible controller [0300]: Advanced Micro Devices, Inc. [AMD/ATI] Granite Ridge [Radeon Graphics] [1002:13c0] (rev c1)
$ sudo lspci -nnv -s 6b:00.0                                                                                                                     masterNM ~/src/pub/github.com/mitchty/nix rtx
6b:00.0 VGA compatible controller [0300]: Advanced Micro Devices, Inc. [AMD/ATI] Granite Ridge [Radeon Graphics] [1002:13c0] (rev c1) (prog-if 00 [VGA controller])
        Subsystem: ASUSTeK Computer Inc. Device [1043:8877]
        Flags: bus master, fast devsel, latency 0, IRQ 47, IOMMU group 19
        Memory at f870000000 (64-bit, prefetchable) [size=256M]
        Memory at df200000 (64-bit, prefetchable) [size=2M]
        I/O ports at e000 [size=256]
        Memory at df700000 (32-bit, non-prefetchable) [size=512K]
        Capabilities: [48] Vendor Specific Information: Len=08 <?>
        Capabilities: [50] Power Management version 3
        Capabilities: [64] Express Legacy Endpoint, IntMsgNum 0
        Capabilities: [a0] MSI: Enable- Count=1/4 Maskable- 64bit+
        Capabilities: [c0] MSI-X: Enable+ Count=4 Masked-
        Capabilities: [100] Vendor Specific Information: ID=0001 Rev=1 Len=010 <?>
        Capabilities: [270] Secondary PCI Express
        Capabilities: [2a0] Access Control Services
        Capabilities: [2b0] Address Translation Service (ATS)
        Capabilities: [2c0] Page Request Interface (PRI)
        Capabilities: [2d0] Process Address Space ID (PASID)
        Capabilities: [410] Physical Layer 16.0 GT/s <?>
        Capabilities: [450] Lane Margining at the Receiver
        Kernel driver in use: amdgpu
        Kernel modules: amdgpu
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Buy a system with an onboard amd gpu and an nvidia gpu with the gpu on an pcie5x16 slot
2. Try to use nvidia prime offloading to offload to the amd gpu when its at a bus location that isn't purely a number
3. Open a github issue.

## Expected behavior

I can pr a fix for the regex presumably this is an oversight or other hardware places on board gpu at a much lower location than this radeon 9950x board.

## Screenshots

## Additional context

Before anyone suggests it, no converting 6b:00.0 to a decimal number does not work, nvidia prime is looking for a pci bus id and that just gets to a graphical setup that doesn't work at all.

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365241
