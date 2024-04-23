From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.4.1 -> 1.7.0
Date: Tue, 23 Apr 2024 17:34:33 +0000
Message-ID: <304761.rc1576635955@nixpkgs.nixlore.dev>
In-Reply-To: <304761.patch.f2033d6f01c9@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev> <304761.patch.f2033d6f01c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761#discussion_r1576635955
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -65,20 +57,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "PREFIX=${placeholder "out"}"
> +    "DESTDIR=${placeholder "out"}"
> +    "PREFIX="
>      "VERSION=${finalAttrs.version}"
>      "INITRAMFS_DIR=${placeholder "out"}/etc/initramfs-tools"
> -    "BCACHEFS_FUSE=${toString fuseSupport}"
> -  ];
> +  ] ++ lib.optional fuseSupport "BCACHEFS_FUSE=1";

Why this change?
