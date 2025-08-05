From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: don't use special treatment for more package sets
Date: Tue, 05 Aug 2025 19:19:11 +0000
Message-ID: <405039.rc2255137365@nixpkgs.nixlore.dev>
In-Reply-To: <405039.rc2251895666@nixpkgs.nixlore.dev>
References: <405039@nixpkgs.nixlore.dev> <405039.rc2251895666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405039#discussion_r2255137365
X-GitHub-Login: emilazy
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

Note that queueing jobs is a significant bottleneck for Hydra even if the packages are already built. Adding 1909 NOP builds is not a trivial cost, though it may be a small one. I would still direct this to `staging` even if we’re okay having the jobs long‐term.
