From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timesyncd: default explicit config to the empty list
Date: Mon, 19 Aug 2024 13:14:14 +0000
Message-ID: <335802.rc1721770790@nixpkgs.nixlore.dev>
In-Reply-To: <335802.patch.cff8c502f124@nixpkgs.nixlore.dev>
References: <335802@nixpkgs.nixlore.dev> <335802.patch.cff8c502f124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335802#discussion_r1721770790
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/timesyncd.nix b/nixos/modules/system/boot/timesyncd.nix
> @@ -16,13 +16,13 @@ with lib;
>          '';
>        };
>        servers = mkOption {
> -        default = config.networking.timeServers;
> -        defaultText = literalExpression "config.networking.timeServers";
> +        default = [ ];
> +        defaultText = literalExpression "[]";

Is this necessary to use `defaultText` with such value?
