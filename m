From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: fix building with llvm
Date: Mon, 03 Feb 2025 18:54:24 +0000
Message-ID: <376889.rc1939873852@nixpkgs.nixlore.dev>
In-Reply-To: <376889.rc1939167656@nixpkgs.nixlore.dev>
References: <376889@nixpkgs.nixlore.dev> <376889.rc1939167656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376889#discussion_r1939873852
X-GitHub-Login: RossComputerGuy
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

For whatever reason, git didn't commit that change when I messed with the patch. The post patch should be gone now.
