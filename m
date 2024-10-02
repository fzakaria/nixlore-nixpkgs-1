From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex-desktop: remove version number from name
Date: Wed, 02 Oct 2024 16:31:48 +0000
Message-ID: <345754.rc1784871664@nixpkgs.nixlore.dev>
In-Reply-To: <345754.patch.4e3b69e11085@nixpkgs.nixlore.dev>
References: <345754@nixpkgs.nixlore.dev> <345754.patch.4e3b69e11085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345754#discussion_r1784871664
X-GitHub-Login: Frontear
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

have you tested that this script works? just wanted to be sure since it seems that this file has existed for a while but was never used in the previous drv
