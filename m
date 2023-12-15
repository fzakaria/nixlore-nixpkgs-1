From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Fri, 15 Dec 2023 02:17:38 +0000
Message-ID: <274319.rc1427481343@nixpkgs.nixlore.dev>
In-Reply-To: <274319.rc1427377556@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.rc1427377556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1427481343
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -109,12 +110,16 @@ backendStdenv.mkDerivation (
> [...]
> -    };
> +    src =
> +      if redistribRelease ? ${redistArch}
> +      then
> +        fetchurl {
> +          url = "https://developer.download.nvidia.com/compute/${redistName}/redist/${
> +            redistribRelease.${redistArch}.relative_path
> +          }";

This was done automatically by the RFC101-style formatter: https://github.com/piegamesde/nixfmt/tree/rfc101-style
