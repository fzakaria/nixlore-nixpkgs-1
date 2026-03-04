From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/hysteria: init
Date: Wed, 04 Mar 2026 01:12:21 +0000
Message-ID: <307601.rc2881285458@nixpkgs.nixlore.dev>
In-Reply-To: <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
References: <307601@nixpkgs.nixlore.dev> <307601.patch.81568e78ed84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307601#discussion_r2881285458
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

For services involving TLS certificates it's nice to additionally add a `useACMEHost` option to use those from `security.acme.certs`.
