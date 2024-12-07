From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Sat, 07 Dec 2024 15:41:14 +0000
Message-ID: <360796.rc1874507018@nixpkgs.nixlore.dev>
In-Reply-To: <360796.patch.7ece479f390f@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.patch.7ece479f390f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1874507018
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -498,7 +525,7 @@ in
>            "network-online.target"
>          ];
>          wantedBy = [ "multi-user.target" ];
> -        path = lib.optional config.boot.zfs.enabled config.boot.zfs.package;
> +        path = [ pkgs.nftables ] ++ lib.optional config.boot.zfs.enabled config.boot.zfs.package;

Other packages that k3s needs are wrapped with the binaries. We should add `nftables` also there to be consistent with other dependencies.

See https://github.com/NixOS/nixpkgs/blob/1d7a088c34ef229519eafd6bee5d5d70a6b9df18/pkgs/applications/networking/cluster/k3s/builder.nix#L361
