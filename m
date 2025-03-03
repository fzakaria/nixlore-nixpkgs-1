From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Mon, 03 Mar 2025 12:37:17 +0000
Message-ID: <379768.rc1977449127@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1954417548@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1954417548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1977449127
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

I've refactored the code a bit to avoid the indentation change and reduce the diff size. Marking this as resolved. Feel free to reopen if there is anything else.
