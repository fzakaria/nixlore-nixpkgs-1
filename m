From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Thu, 14 Dec 2023 23:40:19 +0000
Message-ID: <274319.rc1427409926@nixpkgs.nixlore.dev>
In-Reply-To: <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1427409926
X-GitHub-Login: philiptaron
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

Nice trick. Looks very clean.
