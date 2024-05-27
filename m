From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.mkDerivation: `passthru` attributes for executables, testExecutables and benchExecutables
Date: Mon, 27 May 2024 16:10:18 +0000
Message-ID: <315129.c2133781603@nixpkgs.nixlore.dev>
In-Reply-To: <315129@nixpkgs.nixlore.dev>
References: <315129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315129#issuecomment-2133781603
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The implementation could likely mostly live in nixpkgs with something equivalent as https://github.com/NixOS/cabal2nix/pull/617 being implemented for cabal2nix to list out executable targets. As you can see from the discussion on that PR, there are some reservations about generating this additional metadata, though, mainly code size.

I don't think having individual derivations for the components as you propose would be a good idea, since nixpkgs doesn't have component-level granular derivations, but has one big one for everything. Making tons of variants of the same derivation would cause a lot of needless rebuilds of the same stuff potentially since we can't share the work between derivations. I don't think the idea you propose is as useful if you want to use `.exes.foo` and `.exes.bar` which both depend on the same internal lib, but that library has to be built twice.

(Maybe not the 100% most accurate thing to transfer the issue since it does need some groundwork in cabal2nix, but clicked too fast…)
