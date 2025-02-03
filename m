From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: fix building with llvm
Date: Mon, 03 Feb 2025 10:44:50 +0000
Message-ID: <376889.rc1939167656@nixpkgs.nixlore.dev>
In-Reply-To: <376889.patch.32cd540d8959@nixpkgs.nixlore.dev>
References: <376889@nixpkgs.nixlore.dev> <376889.patch.32cd540d8959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376889#discussion_r1939167656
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

At the point we're doing a fetchpatch and then manually fixing it up in postPatch, it's probably better to just commit a patch file that does the right thing.

(Sorry, I thought I included this in my review yesterday, but it looks like I either forgot to press the button, or GitHub ate it.  Probably the former.)
