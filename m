From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: simplify auto-non-generated using `lib.pipe`
Date: Tue, 25 Mar 2025 18:05:43 +0000
Message-ID: <393152.rc2012667090@nixpkgs.nixlore.dev>
In-Reply-To: <393152.rc2012637083@nixpkgs.nixlore.dev>
References: <393152@nixpkgs.nixlore.dev> <393152.rc2012637083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393152#discussion_r2012667090
X-GitHub-Login: khaneliman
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

> My thought process was having the call binding defined in a let..in block kept the line-length and per-line complexity low on the mapAttrs line.

Yeah, that makes sense. Just was an initial reaction to seeing the extra variables that didn't seem to make sense for usage amounts. Could probably make the `nonGenerated` variable abstract if the idea is to reuse the function later? 

nonGenerated -> pkgDirectory ?
