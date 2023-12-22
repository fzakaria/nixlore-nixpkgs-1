From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Revise Partition Instructions
Date: Fri, 22 Dec 2023 08:09:17 +0000
Message-ID: <276000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276000
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I was working on writing a blog post about how to try impermanence with NixOS in a VM and noticed the NixOS manual now uses `MB` / `GB` instead of `MiB` / `GiB` for the install instructions.

https://github.com/NixOS/nixpkgs/pull/200180 changed `MiB` to `MB` and `GiB` to `GB` in the installation instructions.

The reason for the change primarily had to do with fixing alignment warnings.

### Boot partition size

However, there are [places](https://github.com/NixOS/nixpkgs/blob/b8beeb19768787e180c98f6c5ae6d860a4cf1b39/nixos/doc/manual/installation/installing.chapter.md?plain=1#L248) where the instructions now say MiB, but use MB with `parted`. The 512MB boot partition now ends up being ~488 MiB.

The Arch wiki [mentions](https://wiki.archlinux.org/title/EFI_system_partition#Create_the_partition):

>For early and/or buggy UEFI implementations the size of at least 512 MiB might be needed.

> ... If you plan to install multiple kernels and either mount the partition to /boot or pack the kernels in unified kernel images, you can use 1 GiB to be on the safe side.

Also some other information on the topic: https://askubuntu.com/questions/1313154/how-to-know-the-proper-amount-of-needed-disk-space-for-efi-partition

### Alignment warnings

I have run into this issue as well. My fix at the time was to simply use `cfdisk`, but I realize a TUI workflow isn't the best for documentation purposes.

The reason the change away from IEC units (e.g. MiB to MB) worked is because when using IEC units with parted it won't search around the given location for optimal alignment:
```c
/* If the user specifies the address using IEC units e.g., 4MiB, as in
   parted -s -- $dev mklabel gpt mkpart P-NAME 4MiB -34s
   do not use size of the unit as the range.  Rather, presume that they
   are specifying precisely the starting or ending number,
   and treat "4MiB" just as we would treat "4194304B".  */
case PED_UNIT_KIBIBYTE:
case PED_UNIT_MEBIBYTE:
case PED_UNIT_GIBIBYTE:
case PED_UNIT_TEBIBYTE:
    radius = 0;
    break;
```
The code above from parted `unit.c` is [here](http://git.savannah.gnu.org/cgit/parted.git/tree/libparted/unit.c?h=v3.6#n548). Figured that out when reading [this post](https://unix.stackexchange.com/questions/38164/create-partition-aligned-using-parted/401118#401118).

For context, these are the partition steps for UEFI before the above change from IEC units:
```
# parted /dev/sda -- mklabel gpt
# parted /dev/sda -- mkpart root ext4 512MiB -8GiB
# parted /dev/sda -- mkpart swap linux-swap -8GiB 100%
# parted /dev/sda -- mkpart ESP fat32 1MiB 512MiB
# parted /dev/sda -- set 3 esp on
```
The results of these the above steps look like:

![Screenshot from 2023-12-22 01-21-10](https://github.com/NixOS/nixpkgs/assets/2023546/b33d14af-f975-4341-9d8d-7a8cf19716f2)

I think the `-8GiB` is what's causing alignment issues for most people. One example is [here](https://discourse.nixos.org/t/following-install-gave-warning-the-resulting-partition-is-not-properly-aligned-for-best-performance/5335) where trusktr switched to using percents for the swap partition to fix his alignment issue.

Just out of curiosity, here's what calamares is doing for partitioning (with swap and no hibernate):

![Screenshot from 2023-12-21 21-59-54](https://github.com/NixOS/nixpkgs/assets/2023546/01fb016f-6820-4f9d-b97d-23206f1d4289)
![Screenshot from 2023-12-21 22-06-23](https://github.com/NixOS/nixpkgs/assets/2023546/31f4aa6b-6c2a-409a-89aa-ada366dcec42)

Here's what Pop! OS does:

![Screenshot from 2023-12-21 22-10-50](https://github.com/NixOS/nixpkgs/assets/2023546/18c37be8-c416-4cc4-8aea-4f52c395f564)

## Proposal

I think we should change install instructions to something roughly like this:
```
$ sudo parted
Warning: Unable to open /dev/sr0 read-write (Read-only file system).  /dev/sr0 has been
opened read-only.
GNU Parted 3.6
Using /dev/sr0
Welcome to GNU Parted! Type 'help' to view a list of commands.
(parted) select /dev/vda
Using /dev/vda
(parted) unit MiB
(parted) mklabel gpt
(parted) mkpart ESP fat32 1 513
(parted) set 1 boot on
(parted) mkpart swap linux-swap 513 8705
(parted) mkpart nix 8705 100%
(parted) print
Model: Virtio Block Device (virtblk)
Disk /dev/vda: 30720MiB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags:

Number  Start    End       Size      File system     Name  Flags
 1      1.00MiB  513MiB    512MiB    fat32           ESP   boot, esp
 2      513MiB   8705MiB   8192MiB   linux-swap(v1)  swap  swap
 3      8705MiB  30719MiB  22014MiB                  nix

(parted) align-check optimal 1
1 aligned
(parted) align-check optimal 2
2 aligned
(parted) align-check optimal 3
3 aligned
(parted) ^C
$ lsblk
NAME   MAJ:MIN RM  SIZE RO TYPE MOUNTPOINTS
loop0    7:0    0  3.1G  1 loop /nix/.ro-store
sr0     11:0    1  3.2G  0 rom  /iso
vda    253:0    0   30G  0 disk
├─vda1 253:1    0  512M  0 part
├─vda2 253:2    0    8G  0 part
└─vda3 253:3    0 21.5G  0 part
```
I find it simpler to partition in order and just do swap after the boot partition. Then make the root partition using `100%` of the remaining space.

This also fixes the `boot` partition to be 512 MiB (same as calamares) instead of 488 MiB (due to MB) or 511 MiB (from before).

Perhaps sticking to the `# parted /dev/sda -- ` style instead of `parted` repl is better for documentation purposes though.

The `8705` might be confusing to some people, but it's just 513 + 8192 (8192MiB = 8GiB).

Here's what the above looks like in gparted:

![Screenshot from 2023-12-22 01-55-26](https://github.com/NixOS/nixpkgs/assets/2023546/cb23ad04-b154-46a8-b591-91c1eefc4975)

## Checklist

- [X] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [X] checked [open documentation issues] for possible duplicates
- [X] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276000
