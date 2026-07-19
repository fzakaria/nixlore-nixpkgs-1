From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Sun, 19 Jul 2026 12:22:07 +0000
Message-ID: <367739.c5015692143@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-5015692143
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see nothing wrong with using `finalAttrs.src` in `meta`, especially `finalAttrs.src.rev` as mainstream fetchers that provides `rev` guarentees its availability.

The trickier part is the use of `finalAttrs.src.tag`. As it might become `null` with certain kind of overriding, one should use `lib.defaultTo finalAttrs.src.rev finalAttrs.src.tag` to fallback to `finalAttrs.src.rev` or some proper defaults.
