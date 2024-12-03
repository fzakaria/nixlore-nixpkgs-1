From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Tue, 03 Dec 2024 01:27:37 +0000
Message-ID: <360796.rc1866852234@nixpkgs.nixlore.dev>
In-Reply-To: <360796.rc1865855918@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.rc1865855918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1866852234
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -498,7 +498,7 @@ in
>            "network-online.target"
>          ];
>          wantedBy = [ "multi-user.target" ];
> -        path = lib.optional config.boot.zfs.enabled config.boot.zfs.package;
> +        path = [ pkgs.nftables ] ++ lib.optional config.boot.zfs.enabled config.boot.zfs.package;

> In case, you have explicitly chosen iptables mode and K3s still requires nftables isn't that a bug somewhere else?

Hmm, i searched the kubernetes code, and found it's just an intended behavior, and it's ok with this error. https://github.com/kubernetes/kubernetes/blob/810e9e212ec5372d16b655f57b9231d8654a2179/cmd/kube-proxy/app/server_linux.go#L533

> It should be. Same way there is a extraKubeletConfig, extraKubeProxyConfig is possible.
Likely would be convenient to have a Nix flag to toggle between iptables/nftables matching the host configuration by default.

You're right, i will change code later.
