From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 2
Date: Thu, 29 Aug 2024 23:01:00 +0000
Message-ID: <335618.rc1737402867@nixpkgs.nixlore.dev>
In-Reply-To: <335618.patch.0db184a1321a@nixpkgs.nixlore.dev>
References: <335618@nixpkgs.nixlore.dev> <335618.patch.0db184a1321a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335618#discussion_r1737402867
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/appservice-discord.nix b/nixos/modules/services/matrix/appservice-discord.nix
> @@ -13,14 +10,14 @@ let
> [...]
> +      package = lib.mkPackageOption pkgs "matrix-appservice-discord" { };
>  
> -      settings = mkOption rec {
> -        # TODO: switch to types.config.json as prescribed by RFC42 once it's implemented
> -        type = types.attrs;
> -        apply = recursiveUpdate default;
> +      settings = lib.mkOption rec {
> +        # TODO: switch to lib.types.config.json as prescribed by RFC42 once it's implemented

# 🔥 
Interesting TODO...
