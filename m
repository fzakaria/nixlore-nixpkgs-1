From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Tue, 15 Jul 2025 11:02:42 +0000
Message-ID: <424753.rc2207162096@nixpkgs.nixlore.dev>
In-Reply-To: <424753.patch.a72caaa01cbe@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.patch.a72caaa01cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2207162096
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -319,7 +332,7 @@ in
>        };
>        buCellServDB = {
>          enable = useBuCellServDB;
> -        text = mkCellServDB cfg.cellName cfg.roles.backup.cellServDB;
> +        text = mkCellServDB cfg.roles.backup.cellServDB;
>          target = "openafs/backup/CellServDB";

Add a `mode = "0644";` line as well.
