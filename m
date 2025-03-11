From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Tue, 11 Mar 2025 22:42:06 +0000
Message-ID: <379768.rc1990221338@nixpkgs.nixlore.dev>
In-Reply-To: <379768.patch.eeaac3711eed@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.patch.eeaac3711eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1990221338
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

IIRC `eval` in `evalPackageSet` was meant as a verb (it was a function); the new variable is an attrset? `packageSets`? `platformPackageSets`?

Does the new code generate identical tree structure? AFAIU `python3Packages.tensorflow.x86_64-linux` in `https://hydra.nix-community.org/job/nixpkgs/cuda/python3Packages.tensorflow.x86_64-linux` corresponds to a path in this attrset
