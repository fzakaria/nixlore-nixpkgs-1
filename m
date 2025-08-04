From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic.haskellPackages: fix TemplateHaskell
Date: Mon, 04 Aug 2025 17:02:23 +0000
Message-ID: <383165.rc2252083466@nixpkgs.nixlore.dev>
In-Reply-To: <383165.rc2251939150@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev> <383165.rc2251939150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165#discussion_r2252083466
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -232,7 +230,8 @@ let
>    #
>    # Same as our GHC, unless we're cross, in which case it is native GHC with the
>    # same version, or ghcjs, in which case its the ghc used to build ghcjs.
> -  nativeGhc = buildHaskellPackages.ghc;
> +  setupGhc =

The `setupGhc` situation is already a problem without considering TemplateHaskell at all. Whenever you cross-compile to something that has the same `targetPrefix`, these will collide, no matter whether we don't prefix these two or always prefix both of them. This only doesn't happen because we compile from glibc to musl, but that's just accidental.

How do you suggest to solve this problem otherwise?

---

btw, this also has practical consequences wrt closure size at build time: When I build stuff for `pkgsStatic.haskellPackages`, for example in CI, I need to download **two copies of GHC**, which is really annoying given the size of that package. **I** really wished that `Setup.hs` would be built with the `build->host` compiler *if at all possible*.
