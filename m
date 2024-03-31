From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: in overlays, pull functions from `self`, not `super`
Date: Sun, 31 Mar 2024 19:25:14 +0000
Message-ID: <300416.r1970396029@nixpkgs.nixlore.dev>
In-Reply-To: <300416@nixpkgs.nixlore.dev>
References: <300416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300416#pullrequestreview-1970396029
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Intuitively it makes sense that we'd want to pull functions from `self`/`final` rather than `super`/`prev`, however, I went down a rabbit hole trying to understand why one of the examples in the PR description fails, while the other doesn't, and I *think* I figured out why. It feels like a bug (or just a bad decision) to me, so I'm laying it out here to gather more feedback:

The root of the issue seems to be that `overlays` [gets applied to every stdenv bootstrap stage](https://github.com/NixOS/nixpkgs/blob/c20f6e2799e52d389b6c2294c2b9d0f18f23839e/pkgs/stdenv/linux/default.nix#L209-L212) (and this feels wrong to me).

Previous stdenv bootstrap stages don't use `fetchurl` specifically to avoid the dependency chain paradox, and instead use `fetchurlBoot`. However, since the first example (the one that fails) uses `super`/`prev`'s `fetchurl`, in early stdenv bootstrap stages this will hit a non-working `fetchurl`. There are other things going on in that code as well (for example [this line](https://github.com/NixOS/nixpkgs/blob/c20f6e2799e52d389b6c2294c2b9d0f18f23839e/pkgs/stdenv/linux/default.nix#L206)) which makes me unsure of this conclusion, though.

In any case, this could serve as an indicator that the recommendation to use `super`/`prev` only for the packages we wish to override is sound, but I also wonder whether we want to add any information to the manual at all regarding the dynamic between overlays, `self`/`final` and `super`/`prev` and stdenv bootstrapping stages.

Reviewed-by: DanielSidhion <DanielSidhion@users.noreply.github.com>
