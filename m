From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Tue, 19 Dec 2023 08:46:55 +0000
Message-ID: <275126.rc1431092154@nixpkgs.nixlore.dev>
In-Reply-To: <275126.patch.95ad7433744c@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev> <275126.patch.95ad7433744c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#discussion_r1431092154
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
> @@ -1,20 +1,30 @@
> -{ config, lib, pkgs, ... }:
> -
> -with lib;
> +{ config, lib, ... }:
>  
>  let
>  
> +  inherit (lib) mkIf mkOption types mdDoc optionalString;

Why do you not inherit `concatStringsSep`, `mapAttrsToList`, ... here too?
