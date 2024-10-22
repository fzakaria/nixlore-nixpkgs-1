From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nginx: add strictTransportSecurity options
Date: Tue, 22 Oct 2024 13:37:17 +0000
Message-ID: <350302.rc1810747100@nixpkgs.nixlore.dev>
In-Reply-To: <350302.rc1809357691@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev> <350302.rc1809357691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302#discussion_r1810747100
X-GitHub-Login: SuperSandro2000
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

subdomains can't be on by default. Like already said, that makes way to many assumptions and causes usually havoc. Trailed and tested for you already in the past.
