From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Thu, 13 Feb 2025 12:34:41 +0000
Message-ID: <379768.rc1954417548@nixpkgs.nixlore.dev>
In-Reply-To: <379768.patch.eeaac3711eed@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.patch.eeaac3711eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1954417548
X-GitHub-Login: SomeoneSerge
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

There's probably a way to modify `packagePlatforms` or some other function that avoids indentation changes?
