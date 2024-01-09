From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Tue, 09 Jan 2024 16:00:52 +0000
Message-ID: <274319.rc1446285474@nixpkgs.nixlore.dev>
In-Reply-To: <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1446285474
X-GitHub-Login: SomeoneSerge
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

This is something new. What are the implications, what was the motivation?
