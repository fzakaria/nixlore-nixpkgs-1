From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Tue, 09 Jan 2024 23:05:39 +0000
Message-ID: <274319.rc1446710581@nixpkgs.nixlore.dev>
In-Reply-To: <274319.rc1446285474@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.rc1446285474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1446710581
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -124,14 +125,22 @@ backendStdenv.mkDerivation (
> [...]
>      brokenConditions = { };
>  
> +    # badPlatformsConditions :: AttrSet Bool
> +    # Sets `meta.badPlatforms = meta.platforms` if any of the conditions are true.
> +    # Example: Broken on a specific architecture or when cudaSupport is false (building with CUDA essentially targets)
> +    # a platform which NixOS doesn't have a notion of, otherwise we would specify the platform directly.
> +    badPlatformsConditions = {
> +      "CUDA support is disabled" = !config.cudaSupport;

Since reverted -- the motivation was to see which packages were pulling in CUDA packages irrespective of whether `cudaSupport` was set to true and to investigate the impact of making cudaPackages unavailable when `cudaSupport` is false (by setting `badPlatforms`).

I'm still torn about such change because debugging is rough ("huh! Why are `platforms` and `badPlatforms` the same?") and I haven't found a way to issue a message to user that it's a result of depending on a member of `cudaPackages` without guarding against its use when `cudaSupport` is false.
