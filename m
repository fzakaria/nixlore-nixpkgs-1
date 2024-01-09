From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Tue, 09 Jan 2024 22:51:54 +0000
Message-ID: <274319.rc1446702544@nixpkgs.nixlore.dev>
In-Reply-To: <274319.rc1427801419@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.rc1427801419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1446702544
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -107,15 +109,27 @@ backendStdenv.mkDerivation (
> [...]
> -      }";
> -      inherit (redistribRelease.${redistArch}) sha256;
> +    brokenConditions = {
> +      # Using an unrecognized redistArch
> +      "Unrecognized NixOS platform ${hostPlatform.system}" = redistArch == null;
> +      # Trying to build for a platform that doesn't have a redistributable
> +      "Unsupported NixOS platform (or configuration) ${hostPlatform.system}" = finalAttrs.src == null;
>      };

Since other packages need to be able to override this attribute, I do the actual filtering of values in the attribute set inside of `meta`. Otherwise you're looking at overriding the argument given to the filter function rather than the actual attribute set.
