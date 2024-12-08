From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Sun, 08 Dec 2024 01:19:13 +0000
Message-ID: <360796.rc1874590143@nixpkgs.nixlore.dev>
In-Reply-To: <360796.rc1874510455@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.rc1874510455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1874590143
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

k3s will pass `kubeconfig` to kube-proxy in https://github.com/k3s-io/k3s/blob/4ec261733e241e2baf77684ad5d87ff071d0f00a/pkg/daemons/agent/agent_linux.go#L43 via command line arg `--kube-config` , then kube-proxy will save this arg to `o.config.ClientConnection.Kubeconfig` in https://github.com/kubernetes/kubernetes/blob/master/cmd/kube-proxy/app/options.go#L106 . However, the `o.config` object will be override in https://github.com/kubernetes/kubernetes/blob/master/cmd/kube-proxy/app/options.go#L221 by the kubeProxyConfigurataion object which specified via the `config=path` option.
