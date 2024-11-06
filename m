From: "graysonhead" <graysonhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: Add rcon paremeters to NixOS module
Date: Wed, 06 Nov 2024 15:33:48 +0000
Message-ID: <352267.rc1831254477@nixpkgs.nixlore.dev>
In-Reply-To: <352267.rc1827633029@nixpkgs.nixlore.dev>
References: <352267@nixpkgs.nixlore.dev> <352267.rc1827633029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352267#discussion_r1831254477
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -283,6 +283,23 @@ in
>            Autosaving on connected Windows clients will be disabled regardless of autosave_only_on_server option.
>          '';
>        };
> +      rConPassword = lib.mkOption {
> +        type = lib.types.nullOr lib.types.str;
> +        default = null;
> +        description = ''
> +          Sets the rcon server password.

I managed to get it working with a submodule, but I am not sure how to get it to read the password from a file. I tried a naive implementation like `--rcon-password=$(cat ${password_file})` but Nix kept inserting a backslash in front of the dollar sign for some reason and I wasn't able to figure out why. There is probably a more nix friendly way to accomplish this but I'm not sure what it was and I wasn't able to find any examples.
