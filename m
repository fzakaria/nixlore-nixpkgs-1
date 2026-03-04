From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Wed, 04 Mar 2026 10:51:40 +0000
Message-ID: <307601.rc2883109141@nixpkgs.nixlore.dev>
In-Reply-To: <307601.rc2881285458@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev> <307601.rc2881285458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601#discussion_r2883109141
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hysteria.nix b/nixos/modules/services/networking/hysteria.nix
> @@ -0,0 +1,96 @@
> [...]
> +          cfg.mode
> +          "--config /run/hysteria/config.json"
> +        ];
> +
> +        DynamicUser = true;
> +        RuntimeDirectory = "hysteria";
> +
> +        # For ACME certs

Yes, and for the same reasons why Caddy also have `services.caddy.virtualHosts.<name>.useACMEHost`:

https://v2.hysteria.network/docs/advanced/ACME-DNS-Config/#service-provider-support
> Currently, ACME DNS configuration supports only a few popular DNS service providers, and a sample configuration for these service providers is as follows.

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-servers/caddy/vhost-options.nix#L44
> This is mostly useful if you use DNS challenges but Caddy does not currently support your provider.

Plus, managing all certificates from `security.acme.certs` may potentially be cleaner.
