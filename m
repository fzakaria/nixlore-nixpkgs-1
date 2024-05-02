From: "pillowtrucker" <pillowtrucker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `woeusb-ng`: Missing dependency on `ntfs3g` and requirement for `boot.supportedFilesystems = [ "ntfs" ];`
Date: Thu, 02 May 2024 12:55:16 +0000
Message-ID: <308518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308518
X-GitHub-Login: pillowtrucker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't use woeusb-ng properly. I don't think this thing really works for any windows version with an ISO larger than 4GB, so probably none of them.

This is with no modifications:
```
root@JustinMohnsIPod:/home/wrath/windows-aids/ > woeusb --device ../Win11_23H2_English_x64v2.iso /dev/sda
Error: mkntfs command not found!
Error: Please make sure that ntfs-3g is properly installed!
Dependencies are not met
You may now safely detach the target device
```
This is with ntfs3g installed (missing kernel support I guess ?)
```
root@JustinMohnsIPod:/home/wrath/windows-aids/ > woeusb --device ../Win11_23H2_English_x64v2.iso /dev/sda
WoeUSB v0.2.12
==============================
Mounting source filesystem...
Warning: File /media/woeusb_source_1714657668_1561757/sources/install.wim in source image has exceed the FAT32 Filesystem 4GiB Single File Size Limitation, swiching to NTFS filesystem.
Refer: https://github.com/slacka/WoeUSB/wiki/Limitations#fat32-filesystem-4gib-single-file-size-limitation for more info.
Wiping all existing partition table and filesystem signatures in /dev/sda
/dev/sda: 2 bytes were erased at offset 0x000001fe (dos): 55 aa
/dev/sda: calling ioctl to re-read partition table: Success
Ensure that /dev/sda is really wiped...
Creating new partition table on /dev/sda...
Creating target partition...
Making system realize that partition table has changed...
Wait 3 seconds for block device nodes to populate...
Cluster size has been automatically set to 4096 bytes.
Creating NTFS volume structures.
mkntfs completed successfully. Have a nice day.
Mounting target filesystem...
mount: /media/woeusb_target_1714657668_1561757: unknown filesystem type 'ntfs'.
       dmesg(1) may have more information after failed mount system call.
Error: Unable to mount target media
Error: Unable to mount target filesystem
Unmounting and removing /media/woeusb_source_1714657668_1561757...
You may now safely detach the target device
```
### Notify maintainers
@dezgeg @r-ryantm

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308518
