From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rke2: add rke2 service
Date: Thu, 02 May 2024 14:27:21 +0000
Message-ID: <308090.rc1587735714@nixpkgs.nixlore.dev>
In-Reply-To: <308090.rc1587679380@nixpkgs.nixlore.dev>
References: <308090@nixpkgs.nixlore.dev> <308090.rc1587679380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308090#discussion_r1587735714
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

Yes, that's true. However, if you place a file `my-addon.yaml` in `/var/lib/rancher/rke2/server/manifests/`, the add-on controller will apply every resource in the file. If you now want to let the add-on controller delete the applied resources, you need to pass `--disable my-addon`. This wouldn't be possible with the `disable` option, if it takes an enum.

I guess the important part of the [docs](https://docs.rke2.io/helm#disabling-addons) is 
> in addition to AddOns for any additional manifests placed in the manifests directory
