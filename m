From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterglow-cursors-recolored: init at 0-unstable-2023-10-04
Date: Sat, 10 Feb 2024 16:22:23 +0000
Message-ID: <284617.rc1485188410@nixpkgs.nixlore.dev>
In-Reply-To: <284617.patch.819cbc493784@nixpkgs.nixlore.dev>
References: <284617@nixpkgs.nixlore.dev> <284617.patch.819cbc493784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284617#discussion_r1485188410
X-GitHub-Login: h7x4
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

Attempting to recreate `$out/share/icons` for every single theme to install is a bit wasteful.

```suggestion
    mkdir -p $out/share/icons
    
    ${
      lib.concatMapStringsSep "\n" (theme:
        lib.concatMapStringsSep "\n" (color: ''
          ln -s \
            "$src/colors/${theme}/${color}/dist-${lib.optionalString (theme != "Original") (dist.${theme} + "-")}${lib.toLower color}" \
            "$out/share/icons/Afterglow-Recolored-${theme}-${color}"
        '') colorVariants.${theme}
      ) themeVariants'
    }
```
