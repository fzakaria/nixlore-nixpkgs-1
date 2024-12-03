From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Tue, 03 Dec 2024 07:23:00 +0000
Message-ID: <360796.rc1867171979@nixpkgs.nixlore.dev>
In-Reply-To: <360796.rc1865855918@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.rc1865855918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1867171979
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

> Hmm, i searched the kubernetes code, and found it's just an intended behavior, and it's ok with this error. https://github.com/kubernetes/kubernetes/blob/810e9e212ec5372d16b655f57b9231d8654a2179/cmd/kube-proxy/app/server_linux.go#L533

I still think the nftables should be added directly, not optional. For example, if i switch the kube-proxy mode from `nftable` to `iptables` or `ipvs` , the k3s also need the `nft` to clean the previous nftables rules.
