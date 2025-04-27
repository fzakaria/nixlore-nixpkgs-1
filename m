From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Sun, 27 Apr 2025 19:10:00 +0000
Message-ID: <380092.rc2062701494@nixpkgs.nixlore.dev>
In-Reply-To: <380092.rc2062690958@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev> <380092.rc2062690958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#discussion_r2062701494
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

Okay, thinking about it again, adding `.yazi` won't be needed, since

A) Previously users had to add it themselves anyways
B) Plugins have already completed the migration on their side

So, yeah, my bad; this commit won't be needed. Sorry for causing confusion!
