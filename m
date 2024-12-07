From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Sat, 07 Dec 2024 15:55:08 +0000
Message-ID: <360796.rc1874510455@nixpkgs.nixlore.dev>
In-Reply-To: <360796.patch.7ece479f390f@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.patch.7ece479f390f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1874510455
X-GitHub-Login: rorosen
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

I'm not sure whether I get your comments right, but I think this is a wrong default. K3s actually doesn't use this kubeconfig for kube-proxy. By default it passes kube-proxy the argument `--kubeconfig=/var/lib/rancher/k3s/agent/kubeproxy.kubeconfig`, which is another file. I suggest to make the default `{}`, so that the `--kube-proxy-arg=config=...` gets only passed if a user explicitly changes this option.
