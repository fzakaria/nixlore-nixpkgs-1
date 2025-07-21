From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Mon, 21 Jul 2025 12:48:48 +0000
Message-ID: <424753.rc2219114434@nixpkgs.nixlore.dev>
In-Reply-To: <424753.rc2207151840@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.rc2207151840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2219114434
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

Exactly! And we should be lenient to accept it as long as we can, but we should be string in what we enable the user to produce. So, I am glad that you put out the warning. :) I like it even more than a strict assert, because I believe in not protecting the user from shooting themselves into their foot.
