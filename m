From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: fix build error with llvm
Date: Mon, 23 Sep 2024 18:52:22 +0000
Message-ID: <330048.c2369106360@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048#issuecomment-2369106360
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Once again, we shouldn't be applying patches like this that don't have a patch to an upstream fix,
> 
> Yeah, I just haven't copied it in yet. Not exactly sure how to just curl it in.

No, that's not what I mean.  (I meant to say "path to an upstream fix", oops.)  lore has stable URLs (although whole thread URLs like this one probably aren't), so using fetchurl would be fine.  The problem is applying the patch at all.  Applying patches that have no effort to upstream behind them means that we will be stuck with them forever, making it more and more difficult to update packages as they accumulate.  We should _only_ be applying patches when we know we'll be able to get rid of them at some point in the future (like backporting accepted upstream patches), or if there's no reasonable path to fixing the issue either upstream or in our environment and we judge it to be worth the burden of keeping the patch around forever (or other more niche cases like where we get the patches from another distro that we know will be maintaining them going forward).  This is exactly the same situation as the Meson Zig stuff, and similar to the default LLVM flags one, and it's frustrating and stressful to have to explain it again.  Getting LLVM, Zig etc working is great — I'm really happy to see more diversity of that sort of thing in Nixpkgs — but please stop adding patches or flags overrides to packages in cases where you're not totally confident there's not a better, more maintainable way to fix the problem.

> How would our wrapper cause this?

I'm just going by what I saw in the thread being fetched:

> I think this patch does not fix non-x86 builds.
> It feels to me that NixOS should provide a linker wrapper that does
> not force --dynamic-linker=.
> While it's extremely uncommon (and generally not recommended), certain
> programs invoke the linker directly (instead of using a compiler
> driver).
> Such programs would run into a problem when they make a
> position-dependent executable with no dependency as well.
> I don't feel that NixOS forcing --dynamic-linker= is enough
> justification to change linkers.
