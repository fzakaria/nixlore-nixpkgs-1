From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-repart: support for multiple disks
Date: Tue, 16 Sep 2025 12:20:51 +0000
Message-ID: <389462.c3298416419@nixpkgs.nixlore.dev>
In-Reply-To: <389462@nixpkgs.nixlore.dev>
References: <389462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389462#issuecomment-3298416419
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is a good idea. looking at `systemd-repart (8)`, it either accepts a (single) block device to work on, or is using the one it's booting from:

       If invoked with no arguments, systemd-repart operates on the block device backing the
       root file system partition of the running OS, thus adding and growing partitions of
       the booted OS itself. When called in the initrd, it operates on the block device
       backing /sysroot/ instead, i.e. on the block device the system will soon transition
       into. If --image= is used, it will operate on the specified device or image file. The
       systemd-repart.service service is generally run at boot in the initrd, in order to
       augment the partition table of the OS before its partitions are mounted.

It also reads `repart.d (5)` .conf files from a "global" place, not specific to one block device.

It looks like upstream doesn't consider it as something meant to be used as a multi-disk partitioning tool.

What's your usecase, and did you try to do this on a non-NixOS system? Maybe I'm overlooking something.
