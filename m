From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Encrypted ZFS partition: very slow to boot
Date: Mon, 04 Mar 2024 16:55:27 +0000
Message-ID: <293294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293294
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a ZFS encrypted dataset with an encrypted swap partition (encrypted via luks following [this tutorial](https://unix.stackexchange.com/questions/529047/is-there-a-way-to-have-hibernate-and-encrypted-swap-on-nixos)). When my system boots, after typing the passphrase, I see a message:
```
waiting for device /dev/disk/by-uuid/fe31…
```
where `fe31…` is the uuid of the decrypted swap. After 40 seconds (not sure why, but it runs now two times for the same drive) the message stops and the system boots, but this is really annoying to wait so long.
```
  swapDevices =
    [ {
        device = "/dev/disk/by-uuid/fe31620b-3a1e-480f-a496-bafbcf05f799";
        encrypted = {
          enable = true;
          keyFile = "/mnt-root/root/swap.key";
          label = "decrypted_swap";
          # The encrypted luks partition id is given by lsblk -o name,uuid
          blkDev = "/dev/disk/by-uuid/b29b8b20-5d18-45e1-9057-035abf76dcbf";
        };
      }
    ];
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create an encrypted swap like in https://unix.stackexchange.com/a/529536, as zfs does not support swap. In my case the system runs in an encrypted ZFS pool that I created following the wiki https://wiki.nixos.org/wiki/ZFSç
2. reboot, type your password, and wait

### Expected behavior

I would expect not to wait so long.

### Additional context

Might be related to https://github.com/NixOS/nixpkgs/issues/50346

### Notify maintainers

@Madouura @alyssais you have modified https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1-init.sh recently

@abbradar you typed stuff related to waiting devices

### Metadata

Running 23.11, 79baff8812a0d68e24a836df0a364c678089e2c7

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293294
