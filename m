From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Mon, 21 Oct 2024 20:48:23 +0000
Message-ID: <350302.rc1809511339@nixpkgs.nixlore.dev>
In-Reply-To: <350302.rc1809357691@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev> <350302.rc1809357691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#discussion_r1809511339
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -212,6 +212,86 @@ with lib;
> [...]
> +          existing site you may want to ramp up the value gradually, or set it to
> +          0 to tell clients to drop their HSTS config for this domain.
> +        '';
> +      };
> +
> +      includeSubdomains = mkOption {
> +        type = types.bool;
> +        default = true;

sure, done :)

tbh my attitude was "enableACME is so easy these days" but yeah I guess non-public uses have the potential to be trickier
