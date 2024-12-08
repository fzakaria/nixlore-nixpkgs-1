From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Sun, 08 Dec 2024 14:43:42 +0000
Message-ID: <360796.rc1874855297@nixpkgs.nixlore.dev>
In-Reply-To: <360796.rc1874510455@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.rc1874510455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1874855297
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -434,6 +434,25 @@ in
> [...]
> +
> +    extraKubeProxyConfig = lib.mkOption {
> +      type = with lib.types; attrsOf anything;
> +      default = {
> +        clientConnection = {
> +          kubeconfig = "/etc/rancher/k3s/k3s.yaml";
> +        };
> +      };

> The actual default for `extraKubeProxyConfig` would change the kubeconfig that kube-proxy uses. Of course we could change the default, but this would lead to other problems, for example if k3s changes its defaults or the k3s data dir is changed. I think it would be best to not generate a config for kube-proxy by default, so that k3s can decide which kubeconfig it passes to kube-proxy. However, if somebody configures a custom `extraKubeProxyConfig`, he has to take care of setting `clientConnection.kubeconfig` as mentioned in the option description.

I agree that.
