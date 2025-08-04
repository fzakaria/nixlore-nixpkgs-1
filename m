From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Mon, 04 Aug 2025 15:54:29 +0000
Message-ID: <405039.rc2251895666@nixpkgs.nixlore.dev>
In-Reply-To: <405039.patch.a282257e0a51@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.patch.a282257e0a51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2251895666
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

This causes an additional 1909 packages to be built, which I think is fine.

I do wonder what @stigtsp thinks about this - and whether this would have any effect on the `perl-updates` branch. Would that branch still be needed at all once we build all `perlPackages`? I'm not sure what the hydra job for that branch includes.
