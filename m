From: "mogeko" <mogeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rke2: add rke2 service
Date: Thu, 02 May 2024 14:09:31 +0000
Message-ID: <308090.rc1587705913@nixpkgs.nixlore.dev>
In-Reply-To: <308090.rc1587679380@nixpkgs.nixlore.dev>
References: <308090@nixpkgs.nixlore.dev> <308090.rc1587679380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308090#discussion_r1587705913
X-GitHub-Login: mogeko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/rke2/default.nix b/nixos/modules/services/cluster/rke2/default.nix
> @@ -0,0 +1,276 @@
> [...]
> +      type = types.nullOr types.path;
> +      description = "File path containing rke2 token to use when connecting to the server.";
> +      default = null;
> +    };
> +
> +    disable = mkOption {
> +      type = with types;
> +        listOf (enum [ "rke2-coredns" "rke2-ingress-nginx" "rke2-metrics-server" ]);

I don't rule out that more will be added in the future, but according to this [docs](https://docs.rke2.io/reference/server_config#components) (and my experiment), the default startup of AddOns are just `rke2-coredns`, `rke2-ingress-nginx` and `rke2-metrics-server`.
