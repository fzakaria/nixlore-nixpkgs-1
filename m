From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Mon, 02 Dec 2024 13:41:33 +0000
Message-ID: <360796.rc1865872883@nixpkgs.nixlore.dev>
In-Reply-To: <360796.rc1865855918@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.rc1865855918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1865872883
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

I had considered doing this, but:
1. According to https://kubernetes.io/docs/reference/command-line-tools-reference/kube-proxy/ (`NFTablesProxyMode=true|false (BETA - default=true)`), nftables is the default value since kubernetes 1.31. For reference, my k3s server will report `"Error cleaning up nftables rules" err="could not find nftables binary: exec: \"nft\": executable file not found in $PATH"` even i'm using iptables mode
2. nftables is a kube-proxy argument which can be added via command line args or ConfigMaps, so it is not detectable in nix configuration.

Because above 2 reasons, i think directly add nftables to the path of k3s service is better.
