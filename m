From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakejs: init at 0-unstable-2019-03-26
Date: Mon, 23 Sep 2024 09:21:26 +0000
Message-ID: <338177.rc1771041739@nixpkgs.nixlore.dev>
In-Reply-To: <338177.patch.c00de7b2ac35@nixpkgs.nixlore.dev>
References: <338177@nixpkgs.nixlore.dev> <338177.patch.c00de7b2ac35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338177#discussion_r1771041739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/quakejs.nix b/nixos/modules/services/web-servers/quakejs.nix
> @@ -0,0 +1,207 @@
> [...]
> +      allowedTCPPorts =
> +        optionals (cfg.enable) [ cfg.settings.port ]
> +        ++ optionals (cfg.content-server.enable) [ cfg.content-server.settings.port ]
> +        ++ optionals (cfg.dedicated-server.enable) [ cfg.dedicated-server.port ];
> +    };
> +
> +    services.caddy = {
> +      enable = true;

The default web server we usually use in nixos is nginx. Also right now this module would uncondtionally enable caddy.
