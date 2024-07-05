From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zabbixWeb: Add nginx as webserver, add zabbix 6.4
Date: Fri, 05 Jul 2024 11:07:40 +0000
Message-ID: <318285.rc1666676468@nixpkgs.nixlore.dev>
In-Reply-To: <318285.rc1661059310@nixpkgs.nixlore.dev>
References: <318285@nixpkgs.nixlore.dev> <318285.rc1661059310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318285#discussion_r1666676468
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
> @@ -154,69 +250,104 @@ in
> [...]
> -        session.save_path = ${stateDir}/session
> -      '' + optionalString (config.time.timeZone != null) ''
> -        date.timezone = "${config.time.timeZone}"
> -      '' + optionalString (cfg.database.type == "oracle") ''
> -        extension=${pkgs.phpPackages.oci8}/lib/php/extensions/oci8.so
> -      '';
> +      group =
> +        if cfg.frontend == "httpd" then config.services.httpd.group else config.services.nginx.group;

LGTM!
