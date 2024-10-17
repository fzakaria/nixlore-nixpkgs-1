From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: messages about fd8 and fd9 leaking during stage 1
Date: Thu, 17 Oct 2024 17:57:17 +0000
Message-ID: <342082.c2420157856@nixpkgs.nixlore.dev>
In-Reply-To: <342082@nixpkgs.nixlore.dev>
References: <342082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342082#issuecomment-2420157856
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected this down to the upgrade from 2.03.23 to 2.03.24 (0a4fb986558dd24ffa46088bbb991dc8c3198f49).

## 2.03.23
```text
loading module dm_mod...
running udev...
Starting systemd-udevd version 256.4
Passphrase for /dev/disk/by-uuid/87ea02dc-e8ed-42ad-a9d3-c6568310fa94:
Verifying passphrase for /dev/disk/by-uuid/87ea02dc-e8ed-42ad-a9d3-c6568310fa94... - success
Passphrase for /dev/disk/by-uuid/2c3dd18a-2dac-4a7d-b6c9-d4637067efb6: reused
Verifying passphrase for /dev/disk/by-uuid/2c3dd18a-2dac-4a7d-b6c9-d4637067efb6... - success
starting device mapper and LVM...
mounting none on /...
checking /dev/disk/by-uuid/deee92b6-6838-401f-8851-93b51ad9e25d...
fsck (busybox 1.36.1)
[fsck.ext4 (1) -- /mnt-root/nix] fsck.ext4 -a /dev/disk/by-uuid/deee92b6-6838-401f-8851-93b51ad9e25d
NIXROOT: clean, 11312021/54960128 files, 112000221/219810816 blocks
mounting /dev/disk/by-uuid/deee92b6-6838-401f-8851-93b51ad9e25d on /nix...
mounting /mnt-root/nix/persist/var/lib/nixos on /var/lib/nixos...
mounting /mnt-root/nix/persist/var/log on /var/log...
```

## 2.03.24
```text
loading module dm_mod...
running udev...
Starting systemd-udevd version 256.4
Passphrase for /dev/disk/by-uuid/87ea02dc-e8ed-42ad-a9d3-c6568310fa94:
Verifying passphrase for /dev/disk/by-uuid/87ea02dc-e8ed-42ad-a9d3-c6568310fa94... - success
Passphrase for /dev/disk/by-uuid/2c3dd18a-2dac-4a7d-b6c9-d4637067efb6: reused
Verifying passphrase for /dev/disk/by-uuid/2c3dd18a-2dac-4a7d-b6c9-d4637067efb6... - success
starting device mapper and LVM...
File descriptor 8 (/dev/console) leaked on lvm invocation. Parent PID 1: /nix/store/y4yaramc0amqxvk4y7l4xq3psxf28801-extra-utils/bin/ash
File descriptor 9 (/dev/console) leaked on lvm invocation. Parent PID 1: /nix/store/y4yaramc0amqxvk4y7l4xq3psxf28801-extra-utils/bin/ash
mounting none on /...
checking /dev/disk/by-uuid/deee92b6-6838-401f-8851-93b51ad9e25d...
fsck (busybox 1.36.1)
[fsck.ext4 (1) -- /mnt-root/nix] fsck.ext4 -a /dev/disk/by-uuid/deee92b6-6838-401f-8851-93b51ad9e25d
NIXROOT: clean, 11245775/54960128 files, 111899587/219810816 blocks
mounting /dev/disk/by-uuid/deee92b6-6838-401f-8851-93b51ad9e25d on /nix...
mounting /mnt-root/nix/persist/var/lib/nixos on /var/lib/nixos...
mounting /mnt-root/nix/persist/var/log on /var/log...
```
