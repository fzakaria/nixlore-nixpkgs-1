From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Wed, 12 Mar 2025 00:39:36 +0000
Message-ID: <379768.rc1990354344@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1990221338@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1990221338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1990354344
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

PS I played with
```
❯ nix repl -I nixpkgsRuro=https://github.com/ruro/nixpkgs/archive/fix-release-cuda-eval-errors.tar.gz
nix-repl> orig = import <nixpkgs/pkgs/top-level/release-cuda.nix> { }
nix-repl> new = import <nixpkgsRuro/pkgs/top-level/release-cuda.nix> { }
```
...and everything seems good
