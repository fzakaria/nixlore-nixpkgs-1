From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Fri, 23 May 2025 10:28:37 +0000
Message-ID: <392228.c2903994407@nixpkgs.nixlore.dev>
In-Reply-To: <392228@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#issuecomment-2903994407
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (not actionable for this PR, just thinking out loud)
> 
> When looking at this, I wonder whether we should teach `cabal2nix` to represent the different build targets in a cabal file separately, including their respective dependencies. And then we could have the generic builder build each separately.

This is something I would also be keen on. I created an issue for it here: https://github.com/NixOS/cabal2nix/issues/603. Someone else also has some similar work here: https://github.com/NixOS/cabal2nix/pull/624.

A key issue with something like this is that it would cause an explosion in the size of the generated nix code, so it would have to be an optional thing that isn't enabled in nixpkgs (if I understand the maintainer's viewpoint correctly).
