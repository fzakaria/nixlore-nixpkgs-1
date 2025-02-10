From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate config on build by default
Date: Mon, 10 Feb 2025 14:15:34 +0000
Message-ID: <380894.rc1949138105@nixpkgs.nixlore.dev>
In-Reply-To: <380894.patch.ad8ff68950e7@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev> <380894.patch.ad8ff68950e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894#discussion_r1949138105
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -70,6 +70,28 @@ let
> [...]
> +            fi
> +          ''
> +      )
> +    );
> +
> +  configValidationResult = validateCaddyConfig (
> +    if cfg.adapter != null then cfg.adapter else "caddyfile"
> +  ) cfg.configFile;

Import From Derivation (IFD) is actively discouraged. I'd encourage you to implement this similar to `services.nginx` (through the use of `pkgs.writes.writeNginxConfig`) which writes the configuration file as part of the derivation, but fails to build if it is incorrent.
