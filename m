From: "awilfox" <awilfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Mark ppc64 w/ ELFv2 as unsupported
Date: Thu, 16 May 2024 11:02:48 +0000
Message-ID: <295906.c2114919579@nixpkgs.nixlore.dev>
In-Reply-To: <295906@nixpkgs.nixlore.dev>
References: <295906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295906#issuecomment-2114919579
X-GitHub-Login: awilfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried, but find digging through the gcc packaging of nix quite exhausting.  Everyone I know that used to use nix has switched away, so this is rough.  However, I would be quite surprised if it _wasn't_ something related to the toolchain.

* I didn't see `--enable-secureplt` anywhere, but musl itself shouldn't work without it, so I don't think that's it.
* I didn't see `--enable-decimal-float=no`, but again, I believe that's a default and musl wouldn't work without that being set correctly.
* We enable relro/now [by default](https://cgit.adelielinux.org/packages/tree/system/gcc/002_all_default-relro.patch), so that could be something different.

Perhaps you could compile a very small hello world binary using our toolchain and yours, and check output of `objdump` on both, or even a binary dump if you can make it small enough, to check the difference.

n.b. we don't run valgrind's test suite because a lot of it has hardcoded assumptions conflating endianness with ABI type (BE = ELFv1, EL = ELFv2) when that is incorrect.  The tests that don't have those assumptions pass easily; I think we have around 70% passing on ppc64.  Fixing it is very low on my priority list right now, but I'm hoping to fix up test suites in general in the autumn, and that might be one of them.
