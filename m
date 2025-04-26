From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libselinux: fix build on 32-bit LFS platforms
Date: Sat, 26 Apr 2025 15:08:25 +0000
Message-ID: <391728.c2832306262@nixpkgs.nixlore.dev>
In-Reply-To: <391728@nixpkgs.nixlore.dev>
References: <391728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391728#issuecomment-2832306262
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 'm not sure what's the best way to detect whether the libc participates in the 2038y proofness design or not, but since glibc is the only participant I'm aware of

It's not that other libcs aren't 2038-proof, it's that only Glibc lets you mix 2038-proof and non-2038-proof types.  musl only provides 64-bit types.

> do we only test/care about musl builds with 64-bit platforms?

I certainly don't care about 32-bit platforms, and I've never come across anybody else who does for musl in Nixpkgs either, so I think it's just that nobody noticed.
