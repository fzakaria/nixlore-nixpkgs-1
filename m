From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rke2: add rke2 service
Date: Thu, 02 May 2024 13:54:10 +0000
Message-ID: <308090.rc1587679380@nixpkgs.nixlore.dev>
In-Reply-To: <308090.patch.a642efcdab14@nixpkgs.nixlore.dev>
References: <308090@nixpkgs.nixlore.dev> <308090.patch.a642efcdab14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308090#discussion_r1587679380
X-GitHub-Login: rorosen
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

If this works similar to the disable option in k3s, which it does according to the [docs](https://docs.rke2.io/helm#disabling-addons), you can disable not only built-in add-ons but also any arbitrary manifest from the manifest directory. This shouldn't be an enum but allow any non-empty string.
