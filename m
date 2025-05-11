From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: fix and clean up multiplex builder package selection logic
Date: Sun, 11 May 2025 14:22:35 +0000
Message-ID: <405707.rc2083539870@nixpkgs.nixlore.dev>
In-Reply-To: <405707.rc2083531034@nixpkgs.nixlore.dev>
References: <405707@nixpkgs.nixlore.dev> <405707.rc2083531034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405707#discussion_r2083539870
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
> @@ -50,49 +41,55 @@ let
> [...]
> +
> +  # Releases for our platform and CUDA version.
>    # See ../modules/${pname}/releases/releases.nix
> -  releaseSets = propagatePlatforms evaluatedModules.config.${pname}.releases;
> +  # allPackages :: List Package
> +  allPackages = lib.filter satisfiesCudaVersion (
> +    evaluatedModules.config.${pname}.releases.${redistArch} or [ ]
> +  );

Could just special case the empty list branch
