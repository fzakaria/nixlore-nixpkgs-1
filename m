From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: compsize
Date: Tue, 20 Aug 2024 07:36:38 +0000
Message-ID: <336006.c2298175162@nixpkgs.nixlore.dev>
In-Reply-To: <336006@nixpkgs.nixlore.dev>
References: <336006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336006#issuecomment-2298175162
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is update `btrfs-progs: 6.10 -> 6.10.1` https://github.com/NixOS/nixpkgs/pull/334951
`git revert 18fb00789bea6d59828614989880782311b0245b`
makes it build again on current master

Something there breaks it:
https://github.com/kdave/btrfs-progs/compare/v6.10...v6.10.1

Seems like quite a few things that `compsize` used got removed:
```text
#define gfp_t int
#define GFP_KERNEL 0

#include <errno.h>
#include <string.h>
```
