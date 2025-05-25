From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: revert install script to fix regression for certain firmware
Date: Sun, 25 May 2025 16:56:22 +0000
Message-ID: <410687.c2907943175@nixpkgs.nixlore.dev>
In-Reply-To: <410687@nixpkgs.nixlore.dev>
References: <410687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410687#issuecomment-2907943175
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the `nix-shell -p efibootmgr --run efibootmgr` outputs with and without that commit applied

Collapse/Expand
```console
$ command cat good.txt bad.txt
BootCurrent: 0003
Timeout: 0 seconds
BootOrder: 0003,0001,0005,0006,0007,0023,0024,002D,002E
Boot0000* manjaro       HD(5,GPT,3f7383c5-1417-4c3e-9fe7-b0b97f923e93,0x746e2000,0x24800)/\EFI\manjaro\grubx64.efi
Boot0001* Diskette Drive        BBS(Floppy,Diskette Drive,0x0)0000424f
Boot0003* Limine        HD(1,GPT,00a55fb0-e7d1-01da-d8af-5280e873ed00,0x800,0x96000)/\efi\limine\BOOTX64.EFI
Boot0004* debian        HD(1,GPT,658712ce-0538-45e1-907f-5030c86cbafa,0x1000,0x96000)/\EFI\debian\shimx64.efi
Boot0005* CD/DVD/CD-RW Drive    BBS(CDROM,CD/DVD/CD-RW Drive,0x0)0000424f
Boot0006* Onboard NIC   BBS(Network,Onboard NIC,0x0)0000424f
Boot0007* USB NIC       BBS(128,Realtek PXE B00 D14,0x0)0000424f
Boot0023* M.2 PCIe SSD  BBS(HD,P0: CT1000P3PSSD8,0x0)0000424f
Boot0024* UEFI: CT1000P3PSSD8, Partition 1      HD(1,GPT,00a55fb0-e7d1-01da-d8af-5280e873ed00,0x800,0x96000)/EFI\boot\bootx64.efi0000424f
Boot002D* USB Storage Device    BBS(USB,SanDisk,0x0)0000424f
Boot002E* UEFI: SanDisk, Partition 2    PciRoot(0x0)/Pci(0x14,0x0)/USB(2,0)/HD(2,MBR,0x7e6dd091,0x728c000,0x10000)0000424f

BootCurrent: 0003
Timeout: 0 seconds
BootOrder: 0001,0005,0006,0007,0023,0024,002D,002E
Boot0000* manjaro       HD(5,GPT,3f7383c5-1417-4c3e-9fe7-b0b97f923e93,0x746e2000,0x24800)/\EFI\manjaro\grubx64.efi
Boot0001* Diskette Drive        BBS(Floppy,Diskette Drive,0x0)0000424f
Boot0002* Limine        HD(1,GPT,00a55fb0-e7d1-01da-d8af-5280e873ed00,0x800,0x96000)/\efi\limine\BOOTX64.EFI
Boot0004* debian        HD(1,GPT,658712ce-0538-45e1-907f-5030c86cbafa,0x1000,0x96000)/\EFI\debian\shimx64.efi
Boot0005* CD/DVD/CD-RW Drive    BBS(CDROM,CD/DVD/CD-RW Drive,0x0)0000424f
Boot0006* Onboard NIC   BBS(Network,Onboard NIC,0x0)0000424f
Boot0007* USB NIC       BBS(128,Realtek PXE B00 D14,0x0)0000424f
Boot0023* M.2 PCIe SSD  BBS(HD,P0: CT1000P3PSSD8,0x0)0000424f
Boot0024* UEFI: CT1000P3PSSD8, Partition 1      HD(1,GPT,00a55fb0-e7d1-01da-d8af-5280e873ed00,0x800,0x96000)/EFI\boot\bootx64.efi0000424f
Boot002D* USB Storage Device    BBS(USB,SanDisk,0x0)0000424f
Boot002E* UEFI: SanDisk, Partition 2    PciRoot(0x0)/Pci(0x14,0x0)/USB(2,0)/HD(2,MBR,0x7e6dd091,0x728c000,0x10000)0000424f
```
```patch
diff --git a/good.txt b/bad.txt
index 15c8571..475d29f 100644
--- a/good.txt
+++ b/bad.txt
@@ -1,9 +1,9 @@
 BootCurrent: 0003
 Timeout: 0 seconds
-BootOrder: 0003,0001,0005,0006,0007,0023,0024,002D,002E
+BootOrder: 0001,0005,0006,0007,0023,0024,002D,002E
 Boot0000* manjaro       HD(5,GPT,3f7383c5-1417-4c3e-9fe7-b0b97f923e93,0x746e2000,0x24800)/\EFI\manjaro\grubx64.efi
 Boot0001* Diskette Drive        BBS(Floppy,Diskette Drive,0x0)0000424f
-Boot0003* Limine        HD(1,GPT,00a55fb0-e7d1-01da-d8af-5280e873ed00,0x800,0x96000)/\efi\limine\BOOTX64.EFI
+Boot0002* Limine        HD(1,GPT,00a55fb0-e7d1-01da-d8af-5280e873ed00,0x800,0x96000)/\efi\limine\BOOTX64.EFI
 Boot0004* debian        HD(1,GPT,658712ce-0538-45e1-907f-5030c86cbafa,0x1000,0x96000)/\EFI\debian\shimx64.efi
 Boot0005* CD/DVD/CD-RW Drive    BBS(CDROM,CD/DVD/CD-RW Drive,0x0)0000424f
 Boot0006* Onboard NIC   BBS(Network,Onboard NIC,0x0)0000424f
```
