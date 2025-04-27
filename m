From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Sun, 27 Apr 2025 18:23:45 +0000
Message-ID: <380092.rc2062693122@nixpkgs.nixlore.dev>
In-Reply-To: <380092.rc2062690958@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev> <380092.rc2062690958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#discussion_r2062693122
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
> @@ -67,7 +67,9 @@ let
>          mkdir $out/plugins
>          ${lib.optionalString (plugins != { }) ''
>            ${lib.concatStringsSep "\n" (
> -            lib.mapAttrsToList (name: value: "ln -s ${value} $out/plugins/${name}") plugins
> +            lib.mapAttrsToList (name: value: ''
> +              ln -s ${value} $out/plugins/${name}.yazi
> +            '') plugins

Right, but now each plugin carries it's `main.lua` file into the `${name}.yazi` folder, so I think the title accurately reflects the change, although it's a bit implicit title
