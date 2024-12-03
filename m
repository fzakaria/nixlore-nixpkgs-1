From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Tue, 03 Dec 2024 15:12:56 +0000
Message-ID: <360796.rc1867913819@nixpkgs.nixlore.dev>
In-Reply-To: <360796.rc1865855918@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.rc1865855918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1867913819
X-GitHub-Login: superherointj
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

Okay, add `nftables` by default then.
