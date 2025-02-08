From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.postgresql-libpq-configure: unbreak
Date: Sat, 08 Feb 2025 19:01:51 +0000
Message-ID: <350404.c2645904703@nixpkgs.nixlore.dev>
In-Reply-To: <350404@nixpkgs.nixlore.dev>
References: <350404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350404#issuecomment-2645904703
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Unfortunately, `cabal2nix` uses `BuildInfo` as a basis for the generated expressions. `BuildInfo` is the result of configuring, so all flags are already fixed. So `cabal2nix` doesn't actually have the information available to generate Nix conditionals for cabal conditionals.

I agree that it would interesting to be able to generate expressions like that, but unfortunately it seems that we would to more or less completely reengineer `cabal2nix` to make this possible.

On the amount of hardcoded stuff in cabal2nix, see also https://github.com/NixOS/cabal2nix/issues/504. I think the solution is probably to make all these hardcoded things configurable, e.g. https://github.com/NixOS/cabal2nix/issues/594.
