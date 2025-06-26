From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: support mkfs.ext4 -d with libarchive
Date: Thu, 26 Jun 2025 14:29:12 +0000
Message-ID: <408333.rc2169214638@nixpkgs.nixlore.dev>
In-Reply-To: <408333.rc2168897631@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev> <408333.rc2168897631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333#discussion_r2169214638
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
> @@ -12,6 +13,13 @@
> [...]
>    runCommand,
> +  withLibarchive ? true,
> +  libarchive,
> +  # Break the cyclic dependency with libarchive.
> +  # Will disable ext2fs/ext2_fs.h and EXT2_IOC_GETFLAGS during config.
> +  libarchive' ? libarchive.override {
> +    e2fsprogs = null;
> +  },

In that case they could override libarchive, but there's no reason to override `libarchive'`.
