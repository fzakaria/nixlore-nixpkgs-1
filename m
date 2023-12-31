From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initrd verify stage 2
Date: Sun, 31 Dec 2023 12:28:23 +0000
Message-ID: <273593.c1872936908@nixpkgs.nixlore.dev>
In-Reply-To: <273593@nixpkgs.nixlore.dev>
References: <273593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273593#issuecomment-1872936908
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appologies if this is the wrong place to mention this, @ElvishJerricco 

An alternative I experimented with (and discussed a bit with some people at CCCamp's NixOS tent this year) is using `fs-verity` to perform access-time verification, which solves 2 issues with boot-time verification:
- boot isn't slowed down nearly as much, since all that needs to be checked is that the filesystem has the appropriate root hashes for the Merkle tree of each file in each drv output (rather than actually hash the contents) ;
- TOCTOU (Time Of Check vs. TIme Of Use): this remains secure against an adversary tampering with storage after boot (most straightforward attack would probably be to suspend the system, write to the storage device, then resume it)

I'd be happy to share my experiences with that, and help upstream such a solution; the main issues I ran into were:
- `fs-verity` depends on filesystem support; in particular, ZFS does not support this feature... yet?
- builds shouldn't depend on FS support
  that could be worked around, using a userspace tool to perform the same tree hash as the kernel; `libfsverity` (from `fsverity-utils`) implements this, but its executable does not (yet?) expose the functionality
