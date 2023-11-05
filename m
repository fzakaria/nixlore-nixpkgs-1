From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc bump causes reproducible buffer overflow in privoxy with minimal socks4 config
Date: Sun, 05 Nov 2023 16:36:50 +0000
Message-ID: <265654.c1793785425@nixpkgs.nixlore.dev>
In-Reply-To: <265654@nixpkgs.nixlore.dev>
References: <265654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265654#issuecomment-1793785425
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading through the [release announcement for 2.38-0](https://sourceware.org/pipermail/libc-alpha/2023-July/150524.html), I found the following:
> A new configure option, "--enable-fortify-source", can be used to build the
  GNU C Library with _FORTIFY_SOURCE. The level of fortification can either be
  provided, or is set to the highest value supported by the compiler. If not
  explicitly enabled, then fortify source is forcibly disabled so to keep
  original behavior unchanged.

And e861529 [enabled](https://github.com/NixOS/nixpkgs/commit/e86152986c6e6c563ced037c91403318d5a8b447#diff-13888aa5b47cc92e7297ecd09e3a477abe57cbf432956271a3f75f9bd6ffeb8fR139) source fortification.
It seems likely to me that this may be an issue in privoxy, which is now caught by the new glibc.

**Edit**: Ah, your backtrace seems to confirm that: `#4  0x00007ffff7886749 in __fortify_fail ()`
