From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: compsize
Date: Fri, 23 Aug 2024 02:01:53 +0000
Message-ID: <336006.c2306045460@nixpkgs.nixlore.dev>
In-Reply-To: <336006@nixpkgs.nixlore.dev>
References: <336006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336006#issuecomment-2306045460
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason is update `btrfs-progs: 6.10 -> 6.10.1` #334951 `git revert 18fb00789bea6d59828614989880782311b0245b` makes it build again on current master
>
> Something there breaks it: [kdave/btrfs-progs@v6.10...v6.10.1](https://github.com/kdave/btrfs-progs/compare/v6.10...v6.10.1)
>
> Seems like quite a few things that `compsize` used got removed:
>
> ```
> #define gfp_t int
> #define GFP_KERNEL 0
> 
> #include <errno.h>
> #include <string.h>
> ```
Seems due to this commit: https://github.com/kdave/btrfs-progs/commit/2830e841359e456ab14e48aabaedab8a2276e484
and this: https://github.com/kdave/btrfs-progs/commit/2f297355c9b1c451c3ad2bfd07a368ef69b9b8d7
