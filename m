From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterglow-cursors-recolored: init at 0-unstable-2023-10-04
Date: Sat, 10 Feb 2024 16:30:20 +0000
Message-ID: <284617.rc1485190987@nixpkgs.nixlore.dev>
In-Reply-To: <284617.rc1485188410@nixpkgs.nixlore.dev>
References: <284617@nixpkgs.nixlore.dev> <284617.rc1485188410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284617#discussion_r1485190987
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +        lib.concatMapStringsSep "\n" (color: ''
> +          mkdir -p $out/share/icons
> +          ln -s \
> +            "$src/colors/${theme}/${color}/dist-${lib.optionalString (theme != "Original") (dist.${theme} + "-")}${lib.toLower color}" \
> +            "$out/share/icons/Afterglow-Recolored-${theme}-${color}"
> +        '') colorVariants.${theme}
> +      ) themeVariants'
> +    }

Fixed.
