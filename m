From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: Add authz and authn kubeconfigs to control-plane
Date: Mon, 16 Sep 2024 21:29:40 +0000
Message-ID: <342403.rc1761988026@nixpkgs.nixlore.dev>
In-Reply-To: <342403.patch.0dad492d2147@nixpkgs.nixlore.dev>
References: <342403@nixpkgs.nixlore.dev> <342403.patch.0dad492d2147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342403#discussion_r1761988026
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -75,29 +75,30 @@ let
> [...]
>      };
>  
>      caFile = mkOption {
>        description = "${prefix} certificate authority file used to connect to kube-apiserver.";
>        type = types.nullOr types.path;
> -      default = cfg.caFile;
> +      default = if follows != null then follows.caFile else cfg.caFile;
>        defaultText = literalExpression "config.${opt.caFile}";

I left the description as-is because it's not necessary to expose this cascading defaults mechanism to the user. The default value will still evaluate to the same expression in the end.
