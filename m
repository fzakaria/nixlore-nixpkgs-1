From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Wed, 02 Apr 2025 07:49:48 +0000
Message-ID: <393386.c2771626889@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2771626889
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is what i argumented at the time too.
The point brought up was: `SDL_syswm.h` is mostly intended as an internal header, not stable outwards API - which makes any package using it responsible for bringing in the dependencies itself. I see your point. But also consider all the other consumers of SDL2 that'd be pulling in libX11 unnecessarily.

This is a consideration between closure size and convenience. In an ideal world, no app would use `SDL_syswm` directly and we wouldn't have this problem. But fact is, we have apps using syswm directly, and those are the ones that should be fixed (either by dropping syswm upstream or by supplying libX11 to *only* those that need it).

I'll have a look through the packages using SDL_syswm in a bit to supply libX11 explicitly and in bulk, i now have better tools than to just wait for hydra (not entirely reliable but should catch the vast majority).
