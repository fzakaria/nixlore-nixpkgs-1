From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: can't mount multi-device FS by UUID
Date: Thu, 23 Nov 2023 09:29:15 +0000
Message-ID: <269401.c1824059537@nixpkgs.nixlore.dev>
In-Reply-To: <269401@nixpkgs.nixlore.dev>
References: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401#issuecomment-1824059537
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> insufficient_devices_to_start

This looks like an upstream issue, do only some of your devices show up in `blkid` or `lsblk` with that UUID?

maybe udev needs a trigger for non-partition disks.

try ` udevadm settle` before calling mount, or just use "/dev/sda:/dev/sdb"

Your combination of background compression, and use of targets don't make any sense for having a single group of disks. just use normal compression flag, and drop the targets.
