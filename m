From: "kaduk" <kaduk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Tue, 15 Jul 2025 21:00:32 +0000
Message-ID: <424753.rc2208668194@nixpkgs.nixlore.dev>
In-Reply-To: <424753.rc2207151840@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.rc2207151840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2208668194
X-GitHub-Login: kaduk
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

Hi, upstream openafs maintainer here.  The contents of the server CellServDB are critical for operation and you will run into lots of issues if the content for the local cell is out of date (or has skew across servers).  But the actual code to read the file is the same code regardless of whether it's the client or server file, and checks the entries against what cell we're looking for.  So I don't think there's a fundamental issue with the functioning of the code if there are multiple cells' entries present in the server CellServDB; it's just a community convention to only list the local cell there (and listing other cells there doesn't add any functionality).
