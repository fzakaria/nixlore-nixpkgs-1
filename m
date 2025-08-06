From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Wed, 06 Aug 2025 14:47:04 +0000
Message-ID: <405039.rc2257446832@nixpkgs.nixlore.dev>
In-Reply-To: <405039.rc2251895666@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.rc2251895666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2257446832
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -419,16 +417,8 @@ let
> [...]
>  
> -        # Language packages disabled in https://github.com/NixOS/nixpkgs/commit/ccd1029f58a3bb9eca32d81bf3f33cb4be25cc66
> -
> -        #emacsPackages = packagePlatforms pkgs.emacsPackages;
> -        #rPackages = packagePlatforms pkgs.rPackages;
> +        # Fails CI in its current state
>          ocamlPackages = { };
> -        perlPackages = { };

> > perlPackages is just an alias for perl540Packages which is already being built by Hydra, so these will not cause any more packages to be built by Hydra.
> 
> If that's the case, then we don't need to target `staging`. I'll look into the CI code to see whether we can detect this case and not label these as rebuilds in this case.

Done in #431448. Once that is merged and this PR rebased, we shouldn't have any `perlPackages` related fake rebuilds anymore.
