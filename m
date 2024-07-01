From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zabbixWeb: Add nginx as webserver, add zabbix 6.4
Date: Mon, 01 Jul 2024 13:24:59 +0000
Message-ID: <318285.rc1661051039@nixpkgs.nixlore.dev>
In-Reply-To: <318285.patch.7d3b77d66f63@nixpkgs.nixlore.dev>
References: <318285@nixpkgs.nixlore.dev> <318285.patch.7d3b77d66f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318285#discussion_r1661051039
X-GitHub-Login: aanderse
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

let's do what other modules do... not this
