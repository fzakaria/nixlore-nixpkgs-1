From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: revert install script to fix regression for certain firmware
Date: Sun, 25 May 2025 19:15:26 +0000
Message-ID: <410687.c2908024846@nixpkgs.nixlore.dev>
In-Reply-To: <410687@nixpkgs.nixlore.dev>
References: <410687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410687#issuecomment-2908024846
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kind of, yeah.

However I tried a different approach than you. which didn't work either.

https://github.com/JohnRTitor/nixpkgs/blob/1b490a0622aeb6efb6e5e21a738869833e159551/nixos/modules/system/boot/loader/limine/limine-install.py#L414-L435

Here's what I think is happening there: even if I manually specify the index of the previous limine bootnum like this:
```
sudo /nix/store/inm3z10x8vihcqnpw57if83fbl4x3h0s-efibootmgr-18/bin/efibootmgr -c -d /dev/nvme0n1 -p 6 -l /boot/EFI/limine/BOOTX64.EFI -L Limine --index 0006
```
it will not overwrite 0006 and instead create a new entry. which still ends up putting limine at the top of the boot order anyway.

I have thought of this possible solution:
```
[sudo: authenticate] Password: 
BootCurrent: 0003
Timeout: 1 seconds
BootOrder: 0003,0002,0005,0001
Boot0001* Windows Boot Manager	HD(1,GPT,6f1a7d01-36fd-485b-aa78-0a3788382fea,0x800,0x32000)/\EFI\Microsoft\Boot\bootmgfw.efi0000424f
Boot0002* rEFInd Boot Manager (direct)	HD(6,GPT,aaa26eb0-67b2-4770-861f-40373d17ba26,0x3d243000,0x100000)/\EFI\refind\grubx64.efi
Boot0003* Limine	HD(6,GPT,aaa26eb0-67b2-4770-861f-40373d17ba26,0x3d243000,0x100000)/\efi\limine\BOOTX64.EFI
Boot0005* rEFInd Boot Manager	HD(6,GPT,aaa26eb0-67b2-4770-861f-40373d17ba26,0x3d243000,0x100000)/\EFI\refind\shimx64.efi
```
as per the above output, limine has the bootnum of `0003`.
Boot order is: `0003,0002,0005,0001`

we can save the bootnum in prev_limine_bootnum and we can save the boot order too, prev_boot_order.

after using -c to create the new limine boot entry and the deduplication of Limine entries. we can parse the output to get cur_limine_bootnum.

we can restore the order by a simple replace prev_limine_bootnum in prev_boot_order with cur_limine_bootnum.

`efibootmgr` provides a flag for this `-o` | `--bootorder x, y, z, ...`
```
	-o | --bootorder XXXX,YYYY,ZZZZ,...     Explicitly set BootOrder (hex).
```
I haven't tested the above solution yet though, and I gotta say, efibootmgr has horrible ux design.
```
❯  sudo efibootmgr --help                       
efibootmgr version 18
usage: efibootmgr [options]
	-a | --active         Set bootnum active.
	-A | --inactive       Set bootnum inactive.
	-b | --bootnum XXXX   Modify BootXXXX (hex).
	-B | --delete-bootnum Delete bootnum.
	-c | --create         Create new variable bootnum and add to bootorder at index (-I).
	-C | --create-only    Create new variable bootnum and do not add to bootorder.
	-d | --disk disk      Disk containing boot loader (defaults to /dev/sda).
	-D | --remove-dups    Remove duplicate values from BootOrder.
	-e | --edd [1|3]      Force boot entries to be created using EDD 1.0 or 3.0 info.
	-E | --device num     EDD 1.0 device number (defaults to 0x80).
	    --full-dev-path  Use a full device path.
	    --file-dev-path  Use an abbreviated File() device path.
	-f | --reconnect      Re-connect devices after driver is loaded.
	-F | --no-reconnect   Do not re-connect devices after driver is loaded.
	-g | --gpt            Force disk with invalid PMBR to be treated as GPT.
	-i | --iface name     Create a netboot entry for the named interface.
	-I | --index number   When creating an entry, insert it in bootorder at specified position (default: 0).
	-l | --loader name     (Defaults to "\EFI\nixos\grub.efi").
	-L | --label label     Boot manager display label (defaults to "Linux").
	-m | --mirror-below-4G t|f Mirror memory below 4GB.
	-M | --mirror-above-4G X Percentage memory to mirror above 4GB.
	-n | --bootnext XXXX   Set BootNext to XXXX (hex).
	-N | --delete-bootnext Delete BootNext.
	-o | --bootorder XXXX,YYYY,ZZZZ,...     Explicitly set BootOrder (hex).
	-O | --delete-bootorder Delete BootOrder.
	-p | --part part        Partition containing loader (defaults to 1 on partitioned devices).
	-q | --quiet            Be quiet.
	-r | --driver           Operate on Driver variables, not Boot Variables.
	-t | --timeout seconds  Set boot manager timeout waiting for user input.
	-T | --delete-timeout   Delete Timeout.
	-u | --unicode | --UCS-2  Handle extra args as UCS-2 (default is ASCII).
	-v | --verbose          Print additional information.
	-V | --version          Return version and exit.
	-w | --write-signature  Write unique sig to MBR if needed.
	-y | --sysprep          Operate on SysPrep variables, not Boot Variables.
	-@ | --append-binary-args file  Append extra args from file (use "-" for stdin).
	-h | --help             Show help/usage.
```
