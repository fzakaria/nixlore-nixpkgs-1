From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limine: 9.0.1 -> 9.2.0, update licenses, enable BIOS, run NixOS tests, migrate to finalAttrs
Date: Mon, 17 Mar 2025 13:00:02 +0000
Message-ID: <389272.c2729419099@nixpkgs.nixlore.dev>
In-Reply-To: <389272@nixpkgs.nixlore.dev>
References: <389272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389272#issuecomment-2729419099
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  - NVME primary disk with a separate /boot on ext4 as the first partition

Yep, as programmerlexi pointed out Limine doesn't support ext2/3/4 (only FAT and ISO9660 or whatever the CD file system was is supported)

> IIRC Limine is larger than GRUB and requires some extra space before the boot partition to work correctly? But this is just a theory. I can test this some more tomorrow.

I doubt Limine is larger, or rather large enough to make a difference. This probably happens because it can't find `limine-bios.sys` as there is no FAT file system to read from.
