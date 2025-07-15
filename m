From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Tue, 15 Jul 2025 10:57:42 +0000
Message-ID: <424753.rc2207152397@nixpkgs.nixlore.dev>
In-Reply-To: <424753.patch.a72caaa01cbe@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.patch.a72caaa01cbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2207152397
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -226,8 +239,8 @@ in
>            };
>  
>            cellServDB = mkOption {
> -            default = [ ];
> -            type = with types; listOf (submodule [ { options = cellServDBConfig; } ]);
> +            default = { };
> +            type = cellServDBType cfg.cellName;

Same as above. Only one cell definition should be allowed here.
