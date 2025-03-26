From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate at build-time
Date: Wed, 26 Mar 2025 07:36:43 +0000
Message-ID: <377075.rc2013542494@nixpkgs.nixlore.dev>
In-Reply-To: <377075.rc2013025042@nixpkgs.nixlore.dev>
References: <377075@nixpkgs.nixlore.dev> <377075.rc2013025042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377075#discussion_r2013542494
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -45,21 +45,35 @@ let
> [...]
> +            }
> +            ''
> +              mkdir -p $out
> +              cp "$textPath" $out/Caddyfile
> +
> +              # 'validate' cannot be used for validation, due to log location access
> +              # See https://github.com/caddyserver/caddy/issues/6788
> +              ${lib.getExe cfg.package} adapt --config $out/Caddyfile

Would it be enough to pass `cfg.package` as a native build input on line 53 and then just call `caddy adapt`?
