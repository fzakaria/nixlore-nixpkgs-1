From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Thu, 14 Dec 2023 22:41:24 +0000
Message-ID: <274319.rc1427377556@nixpkgs.nixlore.dev>
In-Reply-To: <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1427377556
X-GitHub-Login: philiptaron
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

I didn't know that this sort of whitespace in the string interpolation worked like this. Nifty if a little hard to read.
