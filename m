From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskell.compiler: automatically populate from expressions in pkgs/development/compilers/ghc
Date: Sat, 15 Feb 2025 13:40:20 +0000
Message-ID: <378063.c2660930130@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063#issuecomment-2660930130
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right that this is probably more complicated than it needs to be. I think a low hanging fruit for improvement would probably be the `defaultVersion` logic which doesn't really have to be in `ghcRules` (the only advantage is that you are sort of nudged into adding it for a new release series, but it also doesn't require it due to ghcHEAD).
I should probably revisit it with a critical eye.

Motivation has mainly two parts:

1. Reduce the amount of duplicated decisions which is a somewhat treacherous part of managing this file since it very much involves correctly copying around stuff and later correctly editing stuff everywhere it is relevant. This problem could be reduced by [dropping GHC versions more aggressively](https://md.darmstadt.ccc.de/FZwe_M9GQwWVnYfO0U4qJA#) which we should do for other reasons as well, though. Also this change reduces the usefulness of full text search a little bit w.r.t. GHC versions.
2. I wanted to centralise the logic that wires up `haskell.*` to the `pkgs` fix point. This logic is currently duplicated in many parts. This logic works [unexpectedly in various ways](https://github.com/NixOS/nixpkgs/issues/235960), so I want to spend some time in the near future figuring out what's wrong. I think it's advantageous to have this logic already centralised if we need to rework it drastically since the change will be less difficult to review.
