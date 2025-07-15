From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Tue, 15 Jul 2025 21:00:54 +0000
Message-ID: <424753.rc2208669229@nixpkgs.nixlore.dev>
In-Reply-To: <424753.rc2207151840@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.rc2207151840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2208669229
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

I'm not advocating for putting multiple cells in the server CSDB; I just don't think there's any point to artificially limiting it in NixOS configuration when a file with multiple cells is syntactically valid.

Even as far back as OpenAFS 1.0, the [same code](https://github.com/openafs/openafs/blob/openafs-ibm-1_0/src/auth/cellconfig.c#L516) is used to parse both the client and server CSDBs, and it correctly filters to ThisCell when [passed NULL by the admin servers](https://github.com/openafs/openafs/blob/openafs-ibm-1_0/src/bozo/bosoprocs.c#L396).

If you really want I guess I can add an assert to check that the final config value only contains an entry for `cfg.cellName`, but I would rather not artificially limit the configs that NixOS can generate.
