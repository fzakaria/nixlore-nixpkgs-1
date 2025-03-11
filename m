From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Tue, 11 Mar 2025 23:59:12 +0000
Message-ID: <379768.rc1990321706@nixpkgs.nixlore.dev>
In-Reply-To: <379768.rc1990221338@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev> <379768.rc1990221338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#discussion_r1990321706
X-GitHub-Login: ruro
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

This refactoring is technically no longer needed. We can drop commit 7d9676c1b7150f3cb76e1ad5035bd18a63fec4eb, if you want (or we can keep the refactoring, but bikeshed the variable name a bit). This commit does not change any behavior (it just inlines the function call that used to be done on line 162).

I just left this refactor in for now, because I found the original structure a bit unintuitive. 

`evalPackageSetPlatforms` is a nested attr**Set** where each leaf contains a list of **Platforms** on which each **Package** should be **eval**uated. I admit that the name could use some improvements.

So for example `evalPackageSetPlatforms.cudaPackages.cudnn == [ "x86_64-linux" ]`, but `evalPackageSetPlatforms.cudaPackages_12_3.cudnn_8_0 == [ ]` (because of the `badPlatformConditions`).

`mapTestOn` then converts this attrset into an attrset of actual jobs that Hydra is going to evaluate/build by looking up those attribute paths in `pkgs`. The only change to the job names were done in a8e9088d1a95b24f3e9557b44f4b1ddaa48ba609 - 0c12821eec1363b9d53a461ed7cca8a967ee3cdf (and those changes should have made the job names match the attr paths **better**). So yes, the job name should match the attribute path in nixpkgs.

I find the current setup a bit easier to follow, because `evalPackageSetPlatforms` has the exact same structure as the explicit/literal attrset defined later in the file (with all the `somepackage = linux;` lines).

Perhaps it should be called something along the lines of `packageSetPlatformsToEval` or `packagePlatformsToEval` or `packageSetPlatforms`.
