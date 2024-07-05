From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zabbixWeb: Add nginx as webserver, add zabbix 6.4
Date: Fri, 05 Jul 2024 11:09:29 +0000
Message-ID: <318285.rc1666677938@nixpkgs.nixlore.dev>
In-Reply-To: <318285.rc1661051039@nixpkgs.nixlore.dev>
References: <318285@nixpkgs.nixlore.dev> <318285.rc1661051039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318285#discussion_r1666677938
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zabbix.nix b/nixos/modules/services/web-apps/zabbix.nix
> @@ -36,6 +36,10 @@ let
>  
>  in
>  {
> +  imports = [
> +  (mkRenamedOptionModule
> +      [ "services" "zabbixWeb" "virtualHost" ] [ "services" "zabbixWeb" "HttpdVirtualHost" ])

Could you elaborate on this?
I figured this is a good way to move preixisting installations to the new option. Previously it only used apache. With this PR nginx is also an option and with this `mkRenamedOptionModule` preexisting installations will continue to work as before
