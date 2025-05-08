From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grub: failed to get blkid info
Date: Thu, 08 May 2025 04:56:26 +0000
Message-ID: <404907.c2861774099@nixpkgs.nixlore.dev>
In-Reply-To: <404907@nixpkgs.nixlore.dev>
References: <404907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404907#issuecomment-2861774099
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://bugzilla.redhat.com/show_bug.cgi?id=902512

> ERROR: superblocks chain: ambivalent result detected (2 filesystems)!

Did you happen to have another filesystem on that partition before you created an ext4?

EDIT: I see what's going on. You actually used to have a zfs volume, which apparently blkid has gotten better at detecting. ~~Let me see if I can repro...~~ I can't reproduce after trying to clobber an ext4 with a zfs and back again. Did you previously have it at an offset than the start of the partition?
