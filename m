From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Thu, 13 Feb 2025 13:12:45 +0000
Message-ID: <379768.rc1954471476@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954417548@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954417548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1954471476
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -69,98 +72,147 @@ let
> [...]
>    packageSets = builtins.filter (lib.strings.hasPrefix "cudaPackages") (builtins.attrNames pkgs);
> -  evalPackageSet = pset: mapTestOn { ${pset} = packagePlatforms pkgs.${pset}; };
> +  evalPackageSetPlatforms = lib.genAttrs packageSets (pset: packagePlatforms pkgs.${pset});
> +
> +  # Explicitly select additional packages to also evaluate
> +  # The desired platforms must be set explicitly here
> +  evalIndividualPackagePlatforms = {
> +    blas = linux;

The indentation change happens, because I want to apply the filtering function **after** the manually specified package set and the `cudaPackages.*`-recursed package set are merged, but **before** `mapTestOn` is applied.

I am not sure, what are you suggesting regarding `packagePlatforms`. That function is only applied to the `cudaPackages.*`-recursed package set, not to the manually-specified package set. I suppose, we could also use `packagePlatforms` for the manually-specified set, but this might be outside the scope of this PR.
