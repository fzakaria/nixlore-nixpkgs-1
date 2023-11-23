From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcachefs: can't mount multi-device FS by UUID
Date: Thu, 23 Nov 2023 08:50:58 +0000
Message-ID: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
Steps to reproduce the behavior:

1. add `"bcachefs"` to `supportedFilesystems` and reboot
2.
```bash
bcachefs format --background_compression=zstd --errors=ro --replicas=2 --foreground_target=ssd --promote_target=ssd --discard --label=ssd.ssd1 /dev/sda --discard --label=ssd.ssd2 /dev/sdb --discard --label=ssd.ssd3 /dev/sdc
```
3.
```bash
mkdir -p /mnt
mount -t bcachefs "UUID=$(bcachefs show-super /dev/sda | grep Ext | awk '{print$3}')" /mnt
```
4. mount doesn't work, dmesg: `bch2_fs_open() bch_fs_open err opening /dev/sdb: insufficient_devices_to_start`

### Expected behavior
Mount works

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

My nixpkgs branch (based on early 23.11): https://github.com/chayleaf/nixpkgs/tree/dbe92cbf44795892d585afc540a9324d773553c8
```
$ bcachefs version
bcachefs tool version 1.3.3
$ uname -a
Linux server 6.7.0-rc2 #1-NixOS SMP Tue Jan  1 00:00:00 UTC 1980 aarch64 GNU/Linux
```
### Notify maintainers

@YellowOnion @Madouura

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269401
