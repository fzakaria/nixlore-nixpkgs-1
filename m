From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Fri, 15 Dec 2023 02:18:07 +0000
Message-ID: <274319.rc1427481533@nixpkgs.nixlore.dev>
In-Reply-To: <274319.rc1427409926@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.rc1427409926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1427481533
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -243,16 +253,14 @@ backendStdenv.mkDerivation (
> [...]
> +      platforms = trivial.pipe supportedRedistArchs [
> +        # Map each redist arch to the equivalent nix system or null if there is no equivalent.
> +        (trivial.flip attrsets.genAttrs flags.getNixSystem)
> +        # Filter out entries which do not have a corresponding nix system
> +        (attrsets.filterAttrs (_: value: value != null))
> +        # Get the remaining nix systems
> +        attrsets.attrValues
> +      ];

Naming things is hard so I prefer to use functions where possible :)
