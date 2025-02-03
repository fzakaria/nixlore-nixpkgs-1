From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: fix building with llvm
Date: Mon, 03 Feb 2025 17:10:15 +0000
Message-ID: <376889.rc1939745372@nixpkgs.nixlore.dev>
In-Reply-To: <376889.rc1939167656@nixpkgs.nixlore.dev>
References: <376889@nixpkgs.nixlore.dev> <376889.rc1939167656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376889#discussion_r1939745372
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga_gfx/package.nix b/pkgs/by-name/ru/rutabaga_gfx/package.nix
> @@ -40,8 +40,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> +  # Adds std::env since it isn't in the current release.
> +  # Drop during the next update.
> +  postPatch = ''
> +    echo "use std::env;" | cat - rutabaga_gfx/build.rs > rutabaga_gfx/build.rs.tmp
> +    mv rutabaga_gfx/build.rs.tmp rutabaga_gfx/build.rs
> +  '';

As I mentioned on Matrix the other day, 0.1.3 is [buggy](https://lore.kernel.org/qemu-devel/ufctubdq3cyltmtgwc4ng2dn6akazaybqvz5f5a6pyvgwmsxw2@3kapq5mvvy7l/).  It's on purpose that we're not on it.  We can upgrade to the next release, whenever it comes, but not 0.1.3.

Anyway, the postPatch can be deleted now, right?
