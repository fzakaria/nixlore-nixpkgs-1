From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: remove version number from name
Date: Wed, 02 Oct 2024 17:01:03 +0000
Message-ID: <345754.rc1784910862@nixpkgs.nixlore.dev>
In-Reply-To: <345754.rc1784871664@nixpkgs.nixlore.dev>
References: <345754@nixpkgs.nixlore.dev> <345754.rc1784871664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345754#discussion_r1784910862
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
> @@ -104,48 +105,52 @@ let
> [...]
> +        libglvnd-1_4_0
> +      ]
> +    }:$PLEX_USR_PATH
> +    LIBGL_DRIVERS_PATH=$PLEX_USR_PATH/dri
> +    ${lib.toShellVars extraEnv}
> +    exec ${plex-desktop}/Plex.sh
>    '';
> +  passthru.updateScript = ./update.sh;

Thanks or checking, I think I needed to add  `export NIXPKGS_ALLOW_UNFREE=1`just before the build step.

With that added, `nix-update plex-desktop --use-update-script` (or just running the script) produces the commit `plex-desktop: 1.101.0 -> 1.102.0` with the correct changes. It's pretty much a carbon copy of  [spotify's update](https://github.com/NixOS/nixpkgs/blob/ce76e7aa78ace4a8cc96582f6d9d2b12eb7606a1/pkgs/applications/audio/spotify/update.sh) script.
