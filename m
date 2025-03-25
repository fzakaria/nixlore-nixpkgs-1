From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: simplify auto-non-generated using `lib.pipe`
Date: Tue, 25 Mar 2025 18:24:40 +0000
Message-ID: <393152.rc2012715003@nixpkgs.nixlore.dev>
In-Reply-To: <393152.rc2012637083@nixpkgs.nixlore.dev>
References: <393152@nixpkgs.nixlore.dev> <393152.rc2012637083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393152#discussion_r2012715003
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
> @@ -33,9 +33,15 @@ let
> [...]
>    nonGeneratedPlugins =
>      self: super:
> -    lib.mapAttrs (name: _: callPackage (./non-generated + "/${name}") { }) (
> -      lib.filterAttrs (name: type: type == "directory") (builtins.readDir ./non-generated)
> -    );
> +    let
> +      nonGenerated = ./non-generated;
> +      call = name: callPackage (nonGenerated + "/${name}") { };

> nonGenerated -> pkgDirectory ?

Or maybe even something like `root` or `dir`?
