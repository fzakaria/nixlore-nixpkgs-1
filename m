From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 02:44:56 +0000
Message-ID: <361573.rc1868641350@nixpkgs.nixlore.dev>
In-Reply-To: <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev> <361573.patch.084db7468f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#discussion_r1868641350
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -30,6 +30,7 @@ let
>    , extraPatches ? []
>    , rev ? "zfs-${version}"
>    , kernelCompatible ? null
> +  , allowNonLTS ? false # Whether to allow usage with unsupported kernels

This is less *allow*, and more perhaps `warnIfNonLTS ? true`.
