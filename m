From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: secure admin API
Date: Tue, 08 Jul 2025 19:59:15 +0000
Message-ID: <389055.rc2193340845@nixpkgs.nixlore.dev>
In-Reply-To: <389055@nixpkgs.nixlore.dev>
References: <389055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389055#discussion_r2193340845
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -306,13 +330,14 @@ in
> [...]
> +      defaultText = literalExpression ''config.services.caddy.admin != "off"'';
>        type = types.bool;
>        description = ''
>          Reload Caddy instead of restarting it when configuration file changes.
>  
>          Note that enabling this option requires the [admin API](https://caddyserver.com/docs/caddyfile/options#admin)
> -        to not be turned off.
> +        to not be turned off (will be turned on by default transitively through the default admin API configuration).

I would use `to be enabled`, `not be turned off` could be confusing
