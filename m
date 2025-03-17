From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] limine: 9.0.1 -> 9.2.0, update licenses, enable BIOS, run NixOS tests, migrate to finalAttrs
Date: Mon, 17 Mar 2025 18:55:57 +0000
Message-ID: <389272.c2730539633@nixpkgs.nixlore.dev>
In-Reply-To: <389272@nixpkgs.nixlore.dev>
References: <389272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389272#issuecomment-2730539633
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * NVME primary disk with a separate /boot on ext4 as the first partition
> 
> Yep, as programmerlexi pointed out Limine doesn't support ext2/3/4 (only FAT and ISO9660 or whatever the CD file system was is supported)

Yep, this was definitely it, I had totally forgotten about this. The last time I was working with Limine it was preparing live images which did indeed have an ISO or FAT32 partition for the partition where Limine was installing the stage3. I've converted the partition to FAT32 and re-installed Limine and it boots successfully 🎉 

> I doubt Limine is larger, or rather large enough to make a difference. This probably happens because it can't find `limine-bios.sys` as there is no FAT file system to read from.

For some more context, this was more a comment from when I was preparing hybrid images. Because of the stage1 -> 2 -> 3 embedding and storage requirements I found I had to be careful about offsets, so I was suspicious I hadn't partitioned the disk correctly. The standard 2048 offset for the first partition  (as created by tools such as `fdisk`, `cfdisk`, etc) is totally fine for Limine and works without issue, so long as you use a supported filesystem.

So yep, I'm happy to say that this works correct for BIOS-boot systems using an MBR partition scheme. So consider this an unofficial approval from me just to record that I reviewed it and found that it all worked on a BIOS system.

I also hit another small script bug when testing the partition index configuration flag, which I've fixed in #390732
