From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on LLVM stdenv
Date: Sun, 16 Jun 2024 16:31:10 +0000
Message-ID: <311930.c2171763556@nixpkgs.nixlore.dev>
In-Reply-To: <311930@nixpkgs.nixlore.dev>
References: <311930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311930#issuecomment-2171763556
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Just curious, what's the difference between libgcc and libgcc_s?
> > I asked the same question and came across these non-authoritative sources:
> > https://unix.stackexchange.com/questions/1812/what-does-libgcc-s-so-contain#comment351740_1812
> > https://stackoverflow.com/questions/4547384/difference-between-lgcc-s-and-gcc
> 
> My current impression is that rust itself is inserting a `-lgcc_s` because it thinks it is needed here.

Yeah, you're right. It looks like the source of the problem is [there](https://github.com/rust-lang/rust/blob/f6236f63d2c2ccbb363cf98f29c994d60ad1eb64/library/unwind/src/lib.rs#L54-L70).
