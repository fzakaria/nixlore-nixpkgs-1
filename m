From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frp: use toml configFile
Date: Wed, 03 Jan 2024 23:01:46 +0000
Message-ID: <274418.rc1441068595@nixpkgs.nixlore.dev>
In-Reply-To: <274418.patch.8b5644684e27@nixpkgs.nixlore.dev>
References: <274418@nixpkgs.nixlore.dev> <274418.patch.8b5644684e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274418#discussion_r1441068595
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -31,15 +31,13 @@ in
> [...]
>          description = mdDoc ''
>            Frp configuration, for configuration options
> -          see the example of [client](https://github.com/fatedier/frp/blob/dev/conf/frpc_legacy_full.ini)
> -          or [server](https://github.com/fatedier/frp/blob/dev/conf/frps_legacy_full.ini) on github.
> +          see the example of [client](https://github.com/fatedier/frp/blob/dev/conf/frpc_full_example.toml)
> +          or [server](https://github.com/fatedier/frp/blob/dev/conf/frps_full_example.toml) on github.
>          '';
>          example = literalExpression ''

This doesn't really need to be a `literalExpression`, since it doesn't contain anything that could evaluate (e.g. `pkgs`, `lib` or `config`)
