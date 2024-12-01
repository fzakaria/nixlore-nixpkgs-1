From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add nftables to Path of k3s service
Date: Sun, 01 Dec 2024 15:54:42 +0000
Message-ID: <360796.rc1864937345@nixpkgs.nixlore.dev>
In-Reply-To: <360796.patch.7ece479f390f@nixpkgs.nixlore.dev>
References: <360796@nixpkgs.nixlore.dev> <360796.patch.7ece479f390f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360796#discussion_r1864937345
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -498,7 +498,7 @@ in
>            "network-online.target"
>          ];
>          wantedBy = [ "multi-user.target" ];
> -        path = lib.optional config.boot.zfs.enabled config.boot.zfs.package;
> +        path = (lib.optional config.boot.zfs.enabled config.boot.zfs.package) ++ [ pkgs.nftables ];

```suggestion
        path = [ pkgs.nftables ] ++ lib.optional config.boot.zfs.enabled config.boot.zfs.package;
```
