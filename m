From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Sun, 08 Dec 2024 15:00:15 +0000
Message-ID: <360796.rc1874899068@nixpkgs.nixlore.dev>
In-Reply-To: <360796.patch.7ece479f390f@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.patch.7ece479f390f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1874899068
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -434,6 +434,21 @@ in
> [...]
>      };
> +
> +    extraKubeProxyConfig = lib.mkOption {
> +      type = with lib.types; attrsOf anything;
> +      default = { };
> +      example = {
> +        mode = "nftables";
> +      };

Sorry, one last thing. As users are expected to set clientConnection.kubeconfig`, it would make sense to show this in the example. Otherwise the example would be an invalid configuration.

```suggestion
      example = {
        mode = "nftables";
        clientConnection.kubeconfig = "/var/lib/rancher/k3s/agent/kubeproxy.kubeconfig";
      };
```
