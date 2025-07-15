From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: improve CellServDB options and add test
Date: Tue, 15 Jul 2025 14:58:13 +0000
Message-ID: <424753.rc2207751695@nixpkgs.nixlore.dev>
In-Reply-To: <424753.rc2207146842@nixpkgs.nixlore.dev>
References: <424753@nixpkgs.nixlore.dev> <424753.rc2207146842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424753#discussion_r2207751695
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -128,9 +128,22 @@ in
> [...]
> -        description = "Definition of all cell-local database server machines.";
> +        default = { };
> +        type = cellServDBType cfg.cellName;
> +        description = ''
> +          Definition of all cell-local database server machines. If a single
> +          list is provided, it will be used as the servers for `cellName`.
> +        '';
> +        example = [

Why is it no longer accurate? The new `cellServDBType` still accepts a list of servers, so this example will work.
