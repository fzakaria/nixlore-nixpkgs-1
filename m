From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Wed, 17 Jul 2024 21:06:41 +0000
Message-ID: <326819.c2234292574@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2234292574
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome. That's extremely useful.

In the short term we can simply mark these with `shadowstack` disabled to try and avoid these problems.

I'm wondering though whether, when we have more time to investigate them individually, we'll find that it's simply the _tests_ doing things that shadow-stack doesn't like. For example - digging into `libxcrypt` my guess is that it's this test https://github.com/besser82/libxcrypt/blob/72f75aa370ae96ccd2cc44ea3cf4182d8679ffbe/test/explicit-bzero.c#L43 that's causing the problem. Shadow-stack allegedly doesn't like `swapcontext()`, which is why they removed it from the _library_ several years ago https://github.com/besser82/libxcrypt/commit/c3f01c72b303cbbb0cc8983120677edee2f3fa4b. But it seems it remains in this test. In this particular case, setting `export GLIBC_TUNABLES=glibc.cpu.x86_shstk=off` in `preCheck` may address the issue and allow us to build `libxcrypt` with `shadowstack` enabled.

But on the other hand I wouldn't want to barge in and "fix" the postgres tests by runtime-disabling shadow-stack, as I've no reason to believe it's not a genuine problem being exhibited. And come to think, runtime-disabling shadow-stack for `libxcrypt`'s tests would surely prevent it catching a hypothetical future *genuine* problem with the actual library.

These runtime-optional security features are a bit of a minefield.

FWIW the postgres failure not responding the `shadowstack` disablement is probably a sign that one of its linked libraries is not completely ok with shadow-stack. Hopefully at some point we'll find it.
