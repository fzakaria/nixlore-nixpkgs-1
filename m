From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Wed, 10 Jan 2024 05:25:32 +0000
Message-ID: <274319.rc1446897058@nixpkgs.nixlore.dev>
In-Reply-To: <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev> <274319.patch.b2f97e14aee2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#discussion_r1446897058
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -284,17 +308,18 @@ backendStdenv.mkDerivation (
> [...]
> +        # Filter out unsupported systems
> +        (builtins.filter (nixSystem: !(strings.hasPrefix "unsupported-" nixSystem)))
> +      ];
> +      badPlatforms =
> +        let
> +          isBadPlatform = lists.any trivial.id (attrsets.attrValues finalAttrs.badPlatformsConditions);
> +        in
> +        lists.optionals isBadPlatform finalAttrs.meta.platforms;

> "huh! Why are platforms and badPlatforms the same?"

Is this less or more confusing than adding just the current platform?
