From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Tue, 15 Jul 2025 14:57:20 +0000
Message-ID: <424753.rc2207749602@nixpkgs.nixlore.dev>
In-Reply-To: <424753.rc2207151840@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.rc2207151840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2207749602
X-GitHub-Login: quentinmit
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

Hm, where does the requirement that it only contain one cell come from? The `CellServDB` manpage says

> The other version is used on servers and *need list only* the database servers in the local cell; in some configurations *it can be a link to the same file* the client uses.

which implies to me that it's acceptable to have multiple cells listed, and indeed the test case passes with two cells in the server CellServDB.
