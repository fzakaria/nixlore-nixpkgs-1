From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afterglow-cursors-recolored: init at 0-unstable-2023-10-04
Date: Sat, 10 Feb 2024 14:48:00 +0000
Message-ID: <284617.rc1485147906@nixpkgs.nixlore.dev>
In-Reply-To: <284617.rc1470090080@nixpkgs.nixlore.dev>
References: <284617@nixpkgs.nixlore.dev> <284617.rc1470090080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284617#discussion_r1485147906
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/afterglow-cursors-recolored/package.nix b/pkgs/by-name/af/afterglow-cursors-recolored/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  meta = with lib; {
> +    description = "Recolors of the original Afterglow Cursors";
> +    homepage = "https://github.com/TeddyBearKilla/Afterglow-Cursors-Recolored";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = platforms.all;
> +    license = licenses.gpl3Plus;
> +  };
> +}

Almost, but rather with `ln -s`. (Added newlines for a bit more readabilty)

```nix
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
