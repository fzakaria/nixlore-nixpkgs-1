From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: 2.2.0 -> 2.2.1; zfsUnstable: 2.2.1-unstable-2023-10-21 -> 2.2.1
Date: Thu, 23 Nov 2023 06:09:23 +0000
Message-ID: <269097.c1823860621@nixpkgs.nixlore.dev>
In-Reply-To: <269097@nixpkgs.nixlore.dev>
References: <269097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269097#issuecomment-1823860621
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it might be still broken and/or even more broken.
https://github.com/openzfs/zfs/issues/15533

The fix appears to maybe be unrelated to block cloning (`zfs.zfs_dmu_offset_next_sync=0`).

It may be better to inject that parameter in since it is incompatible with 2.1 at this point (it appears bug may also be present in 2.1 as well).
