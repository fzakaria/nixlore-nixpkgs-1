From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Fri, 04 Oct 2024 14:05:40 +0000
Message-ID: <344665.c2393795921@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2393795921
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Even when building with a stdenv where ld is ld.lld and not binutils
> > ld, the build somehow picks up binutils ld for linking. This prevents
> > features from working that require ld.lld.
> 
> This sounds very strange — where does binutils ld even come from in an lld stdenv?

That's an excellent question. But you can check yourself:

```console
# Before this PR:
❯ cat $(nix-build -A pkgsLLVM.linux_latest.configfile) | grep LD_IS_
CONFIG_LD_IS_BFD=y
```

```console
# After this PR:
❯ cat $(nix-build -A pkgsLLVM.linux_latest.configfile) | grep LD_IS_
CONFIG_LD_IS_LLD=y
```
