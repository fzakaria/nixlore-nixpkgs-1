From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add configureNginx option
Date: Mon, 01 Sep 2025 11:17:58 +0000
Message-ID: <385637.rc2313674485@nixpkgs.nixlore.dev>
In-Reply-To: <385637.rc2312624013@nixpkgs.nixlore.dev>
References: <385637@nixpkgs.nixlore.dev> <385637.rc2312624013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385637#discussion_r2313674485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -380,6 +390,27 @@ in
> [...]
> +          virtualHosts.${cfg.domain} = {
> +            forceSSL = lib.mkDefault true;
> +            locations = {
> +              "/".proxyPass = "http://paperless";
> +              "/static/" = {
> +                root = config.services.paperless.package;
> +                extraConfig = ''
> +                  rewrite ^/(.*)$ /lib/paperless-ngx/$1 break;

The rewrite logic is a bit weird here but I tested this in depth a while ago.
