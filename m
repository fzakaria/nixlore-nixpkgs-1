From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Wed, 12 Mar 2025 00:37:47 +0000
Message-ID: <379768.rc1990352531@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1990221338@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1990221338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1990352531
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -69,9 +72,13 @@ let
>      ;
>  
>    # Package sets to evaluate whole
> +  # Derivations from these package sets are selected based on the value
> +  # of their meta.{hydraPlatforms,platforms,badPlatforms} attributes
>    packageSets = builtins.filter (lib.strings.hasPrefix "cudaPackages") (builtins.attrNames pkgs);
> -  evalPackageSet = pset: mapTestOn { ${pset} = packagePlatforms pkgs.${pset}; };
> +  evalPackageSetPlatforms = lib.genAttrs packageSets (pset: packagePlatforms pkgs.${pset});

> The only change to the job names was done in https://github.com/NixOS/nixpkgs/commit/a8e9088d1a95b24f3e9557b44f4b1ddaa48ba609.

Ah, gotcha. H'm I really can't remember why I did `${pset} = ...` in the first place

> We can drop commit https://github.com/NixOS/nixpkgs/commit/7d9676c1b7150f3cb76e1ad5035bd18a63fec4eb, if you want (or we can keep the refactoring, but bikeshed the variable name a bit)

Either of the two options sounds fine
