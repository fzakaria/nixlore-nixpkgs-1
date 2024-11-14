From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: make customizable
Date: Thu, 14 Nov 2024 19:43:35 +0000
Message-ID: <347776.rc1842800832@nixpkgs.nixlore.dev>
In-Reply-To: <347776.patch.d3c8c86ac4b5@nixpkgs.nixlore.dev>
References: <347776@nixpkgs.nixlore.dev> <347776.patch.d3c8c86ac4b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347776#discussion_r1842800832
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/freecad-utils.nix b/pkgs/by-name/fr/freecad/freecad-utils.nix
> @@ -0,0 +1,99 @@
> [...]
> +          ];
> +        });
> +      override = f: makeCustomizable (freecad.override f);
> +      overrideAttrs = f: makeCustomizable (freecad.overrideAttrs f);
> +    };
> +in
> +{
> +  inherit makeCustomizable;

What's the point of this huge `let ... in` when all it has inside is `makeCustomizable`, that is being returned at the end?
