From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Mon, 22 Apr 2024 09:17:59 +0000
Message-ID: <305132.rc1574422757@nixpkgs.nixlore.dev>
In-Reply-To: <305132.rc1573921267@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.rc1573921267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1574422757
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/simplesamlphp.nix b/nixos/modules/services/web-apps/simplesamlphp.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    services.nginx.virtualHosts = lib.mapAttrs' (phpfpmName: opts: let
> +    in
> +      lib.nameValuePair opts.localDomain (lib.mkIf opts.configureNginx {
> +        locations."^~ /saml/" = {
> +          alias = "${opts.package}/share/php/simplesamlphp/www/";
> +          extraConfig = ''
> +              location ~ ^(?<prefix>/saml)(?<phpfile>.+?\.php)(?<pathinfo>/.*)?$ {

nginx NixOS module doesn't support nested locations.
