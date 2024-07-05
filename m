From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zabbixWeb: Add nginx as webserver, add zabbix 6.4
Date: Fri, 05 Jul 2024 12:58:26 +0000
Message-ID: <318285.rc1666779499@nixpkgs.nixlore.dev>
In-Reply-To: <318285.rc1661061165@nixpkgs.nixlore.dev>
References: <318285@nixpkgs.nixlore.dev> <318285.rc1661061165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318285#discussion_r1666779499
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
> @@ -215,10 +254,28 @@ in
> [...]
> -        '';
> +          '';
>        } ];
>      };
> 
> +    services.nginx = mkIf (cfg.frontend == "nginx") {
> +        enable = true;
> +        virtualHosts.${cfg.hostname} = mkMerge [

thanks for doing the leg work then!
