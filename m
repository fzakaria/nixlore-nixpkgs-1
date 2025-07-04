From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Fri, 04 Jul 2025 11:17:07 +0000
Message-ID: <422342.c3035688412@nixpkgs.nixlore.dev>
In-Reply-To: <422342@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#issuecomment-3035688412
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remove ghcjs specific code from generic-builder.nix. I'd love to hear input on this. In theory, there is some value in keeping it, but I also don't see how we are going to correctly maintain this conditional code going forward. It also looks like it would make some things much simpler.

+many for removal. generic-builder is already complex enough and hard enough to maintain, every simplification is a big benefit. If somebody wants to keep using this, they will need to use an older nixpkgs instance with this still available - and then add the patches they need on top. It's just unrealistic to assume we can manage to keep this working without being able to test. We already see GHC on darwin regressing lately - and I'm sure this is related to not building it regularly in the haskell-updates hydra report anymore. There is no reason to assume it would work better for ghcjs.
