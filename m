From: "chessai-ar" <chessai-ar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/make-disk-image.nix: fix to reserve correct number of inodes
Date: Mon, 09 Mar 2026 16:42:52 +0000
Message-ID: <295874.c4025136825@nixpkgs.nixlore.dev>
In-Reply-To: <295874@nixpkgs.nixlore.dev>
References: <295874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295874#issuecomment-4025136825
X-GitHub-Login: chessai-ar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue at work - tried your patch (thanks for making it!)

But got the following (last line shows the actual error)
```
installation finished!
Model:  (file)
Disk /build/nixos.raw: 62.9GB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags: 

Number  Start   End     Size    File system  Name     Flags
 1      1049kB  2097kB  1049kB               no-fs    bios_grub
 2      2097kB  62.9GB  62.9GB  ext4         primary

Warning: The kernel is still using the old partition table.
The new table will be used at the next reboot or after you
run partprobe(8) or kpartx(8)
The operation has completed successfully.
mkfs.ext4: bad num inodes - -F
```

EDIT:
It seems that when diskSize is not auto, this current code skips the block where numInodes and requiredInodes are computed, but then still tries to use $requiredInodes in the mkfs command. I think the inode calculation needs to come before the if/else block.
