From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 1
Date: Thu, 29 Aug 2024 03:53:14 +0000
Message-ID: <335603.rc1735532605@nixpkgs.nixlore.dev>
In-Reply-To: <335603.patch.07d3ecf363d5@nixpkgs.nixlore.dev>
References: <335603@nixpkgs.nixlore.dev> <335603.patch.07d3ecf363d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335603#discussion_r1735532605
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/deliantra-server.nix b/nixos/modules/services/games/deliantra-server.nix
> @@ -49,25 +46,25 @@ in {
> [...]
> -    configFiles = mkOption {
> -      type = types.attrsOf types.str;
> +    configFiles = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.str;
>        description = ''
>          Contents of the server configuration files. These will be appended to
> -        the example configurations the server comes with and overwrite any
> +        the example configurations the server comes with and overwrite lib.any

revert
