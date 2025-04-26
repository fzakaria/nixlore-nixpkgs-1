From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build on 32-bit LFS platforms
Date: Sat, 26 Apr 2025 15:23:28 +0000
Message-ID: <391728.c2832315341@nixpkgs.nixlore.dev>
In-Reply-To: <391728@nixpkgs.nixlore.dev>
References: <391728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391728#issuecomment-2832315341
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not that other libcs aren't 2038-proof, it's that only Glibc lets you mix 2038-proof and non-2038-proof types. musl only provides 64-bit types.

I know, [y2038 proofness design](https://sourceware.org/glibc/wiki/Y2038ProofnessDesign) refers to the whole `_TIME_BITS` macro system. AFAIK glibc is the only libc that follows this design, the rest fixed the problem by breaking ABI and making ino_t unconditionally 64-bit

> I guess I did — surprising to me that it built…

yeah, it does build, just with the symbol renamed to [...]add64 since the define affects both prototype and definition in the .c

> I certainly don't care about 32-bit platforms, and I've never come across anybody else who does for musl in Nixpkgs either, so I think it's just that nobody noticed.

ah okay, that expains it then :)
