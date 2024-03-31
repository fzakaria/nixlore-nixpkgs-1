From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Sun, 31 Mar 2024 21:30:18 +0000
Message-ID: <300512.c2028909698@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-2028909698
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any more details about my NixOS config that might be relevant that I could provide to help? `/tmp` where builds happen (to my knowledge) is part of my root subvolume on btrfs for me with mount options `rw,noatime,nodiratime,compress=zstd:3,ssd,discard=async,space_cache=v2,subvolid=1339,subvol=/@,x-initrd.mount` . What fs are you using for your builds? I feel like that might be relevant

The failure is on an `ext3` filesystem. The passes are all `zfs` and `ext4`. 

ext[34] mount options: `rw,relatime`
zfs mount options: `rw,relatime,xattr,noacl`

A quick [comparison](https://ark.intel.com/content/www/us/en/ark/compare.html?productIds=75464,130411) between the `E3-1275-v3` (passes) and the `i7-8705G` (fails) shows they support the same instruction set extensions: `Intel® SSE4.1, Intel® SSE4.2, Intel® AVX2`. 

I'll try spinning up a VM with an `ext3` filesystem and see if that can reproduce it.
