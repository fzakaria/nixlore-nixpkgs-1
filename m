From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Tue, 15 Jul 2025 10:57:22 +0000
Message-ID: <424753.rc2207151840@nixpkgs.nixlore.dev>
In-Reply-To: <424753.patch.a72caaa01cbe@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.patch.a72caaa01cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2207151840
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -128,9 +128,22 @@ in
>        };
>  
>        cellServDB = mkOption {
> -        default = [ ];
> -        type = with types; listOf (submodule [ { options = cellServDBConfig; } ]);
> -        description = "Definition of all cell-local database server machines.";
> +        default = { };
> +        type = cellServDBType cfg.cellName;

I understand the sentiment of the change, but for servers, a `CellServDB` must only contain the servers' own cell. So, the option should not allow for defining more than one cell.
