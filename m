From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] zfs_2_2: 2.2.3 -> 2.2.4; zfs_unstable: 2.2.3-unstable-2024-04-09 -> 2.2.4
Date: Mon, 06 May 2024 04:19:48 +0000
Message-ID: <309454.rc1590528807@nixpkgs.nixlore.dev>
In-Reply-To: <309454.patch.8bc38074951c@nixpkgs.nixlore.dev>
References: <309454@nixpkgs.nixlore.dev> <309454.patch.8bc38074951c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309454#discussion_r1590528807
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-libzfs/default.nix b/pkgs/development/python-modules/py-libzfs/default.nix
> @@ -2,21 +2,30 @@
> [...]
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/truenas/py-libzfs/commit/b5ffe1f1d6097df6e2f5cc6dd3c968872ec60804.patch";
> +      hash = "sha256-6r5hQ/o7c4vq4Tfh0l1WbeK3AuPvi+1wzkwkIn1qEes=";
> +    })
> +  ];
> +
>    nativeBuildInputs = [ cython ];

main difference was cython vs cython_0
