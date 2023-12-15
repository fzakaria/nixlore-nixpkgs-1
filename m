From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Fri, 15 Dec 2023 10:16:44 +0000
Message-ID: <274319.rc1427801419@nixpkgs.nixlore.dev>
In-Reply-To: <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1427801419
X-GitHub-Login: SomeoneSerge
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

The `brokenConditions` you implemented for `torch` had slightly different semantics, which was also closer to the [warnings RFC](https://github.com/NixOS/rfcs/blob/c65c8321782b40844167beb48818471f70900d9d/rfcs/0127-issues-warnings.md#detailed-design): the valid-ness test was just `brokenConditions == {}` 🤔
