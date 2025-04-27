From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Sun, 27 Apr 2025 18:10:17 +0000
Message-ID: <380092.rc2062690958@nixpkgs.nixlore.dev>
In-Reply-To: <380092.patch.f698e18f9b90@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev> <380092.patch.f698e18f9b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#discussion_r2062690958
X-GitHub-Login: khaneliman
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

Looks like this commit is misleading, now. Could be pulled out or squashed into one of the others
