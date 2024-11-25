From: "TheButlah" <TheButlah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MBR partitioned LiveUSB doesnt work on newer UEFI-only systems
Date: Mon, 25 Nov 2024 22:23:04 +0000
Message-ID: <359140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359140
X-GitHub-Login: TheButlah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The official nixos liveusb does not work on newer UEFI only systems such as the new [Asus NUC 13](https://www.amazon.com/gp/product/B0CYBMSJ2K). These systems seem to not be able to boot any MBR partitioned liveusbs. The official Ubuntu installer works for example, (it is GPT partitioned) but netboot.xyz does not. The option to boot from the liveusb for NixOS and netboot.xyz dont even appear in the boot options, but ubuntu does.

BTW, the [lattepanda](https://www.lattepanda.com/) machines also seem to not be able to boot the official installer, for the same reason.

## Steps To Reproduce

Have a newer, UEFI-only and GPT-only system. Disable Secure Boot. Install official liveusb, notice that it doesn't show up in the boot options.

Here is my system, for example:
```
❯ cat /sys/devices/virtual/dmi/id/board_{vendor,name,version}
Intel Corporation
NUC13ANBi7
M89645-203
```
```
❯ lspci
00:00.0 Host bridge: Intel Corporation Raptor Lake-P/U 4p+8e cores Host Bridge/DRAM Controller
00:02.0 VGA compatible controller: Intel Corporation Raptor Lake-P [Iris Xe Graphics] (rev 04)
00:06.0 PCI bridge: Intel Corporation Raptor Lake PCIe 4.0 Graphics Port
00:07.0 PCI bridge: Intel Corporation Raptor Lake-P Thunderbolt 4 PCI Express Root Port #0
00:07.2 PCI bridge: Intel Corporation Raptor Lake-P Thunderbolt 4 PCI Express Root Port #2
00:08.0 System peripheral: Intel Corporation GNA Scoring Accelerator module
00:0a.0 Signal processing controller: Intel Corporation Raptor Lake Crashlog and Telemetry (rev 01)
00:0d.0 USB controller: Intel Corporation Raptor Lake-P Thunderbolt 4 USB Controller
00:0d.2 USB controller: Intel Corporation Raptor Lake-P Thunderbolt 4 NHI #0
00:0d.3 USB controller: Intel Corporation Raptor Lake-P Thunderbolt 4 NHI #1
00:14.0 USB controller: Intel Corporation Alder Lake PCH USB 3.2 xHCI Host Controller (rev 01)
00:14.2 RAM memory: Intel Corporation Alder Lake PCH Shared SRAM (rev 01)
00:14.3 Network controller: Intel Corporation Raptor Lake PCH CNVi WiFi (rev 01)
00:15.0 Serial bus controller: Intel Corporation Alder Lake PCH Serial IO I2C Controller #0 (rev 01)
00:15.1 Serial bus controller: Intel Corporation Alder Lake PCH Serial IO I2C Controller #1 (rev 01)
00:16.0 Communication controller: Intel Corporation Alder Lake PCH HECI Controller (rev 01)
00:17.0 SATA controller: Intel Corporation Alder Lake-P SATA AHCI Controller (rev 01)
00:1d.0 PCI bridge: Intel Corporation Alder Lake PCI Express Root Port #9 (rev 01)
00:1f.0 ISA bridge: Intel Corporation Raptor Lake LPC/eSPI Controller (rev 01)
00:1f.3 Multimedia audio controller: Intel Corporation Raptor Lake-P/U/H cAVS (rev 01)
00:1f.4 SMBus: Intel Corporation Alder Lake PCH-P SMBus Host Controller (rev 01)
00:1f.5 Serial bus controller: Intel Corporation Alder Lake-P PCH SPI Controller (rev 01)
01:00.0 Non-Volatile memory controller: Samsung Electronics Co Ltd NVMe SSD Controller PM9A1/PM9A3/980PRO
56:00.0 Ethernet controller: Intel Corporation Ethernet Controller I226-V (rev 04)
```
## Expected behavior

The official nixos installer should work out of the box, and be GPT partitioned.

## Additional context

Allegedly you can use nixos-generators to create a raw-efi image for the purposes of booting, but this doesnt work for me because it conflicts with the nixos installer's settings.

I've also tried using disko, but I guess I am not smart enough to figure out how to create a liveusb with it. and [creating a regular raw disk](https://github.com/TheButlah/scratch/tree/a3bd6803885ce6a2f83dd4bd3b47179e20a09399) boots in qemu but not on the NUC. Maybe I'm doing something wrong.

Either way, resorting to these third party tools is a pain, and hard for beginners.

## Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.05 (Uakari), 24.05.20240830.6e99f2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/1h99qq6970gkx3j0m9w4yrrl9y99y1nk-source`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359140
