From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Mon, 30 Dec 2024 13:54:28 +0000
Message-ID: <361257.rc1899560256@nixpkgs.nixlore.dev>
In-Reply-To: <361257.patch.6e18e96aa01a@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.patch.6e18e96aa01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1899560256
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -1,12 +1,9 @@
> [...]
> -with lib;
> -
>  let
>    inherit (lib.types) attrsOf coercedTo listOf oneOf str int bool;
>    cfg = config.services.smartdns;
>  
> -  confFile = pkgs.writeText "smartdns.conf" (with generators;
> +  confFile = pkgs.writeText "smartdns.conf" (with lib.generators;

Maybe also remove `with lib.generators;`?
