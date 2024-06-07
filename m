From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 16:25:09 +0000
Message-ID: <317861.rc1631444144@nixpkgs.nixlore.dev>
In-Reply-To: <317861.patch.55fcb63b2c3c@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev> <317861.patch.55fcb63b2c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#discussion_r1631444144
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/default.nix b/pkgs/development/compilers/zig/0.13/default.nix
> @@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      for file in ../doc/langref/*.zig; do
>        stage3/bin/zig run ../tools/doctest.zig -- --zig $PWD/stage3/bin/zig --cache-root cache-root -i "$file" -o "codedir/$(basename "$file").out"
> +      cp "$file" codedir/

1. Why this copy? Can't this file be generated already inside codedir in the previous command?
2. this should be squashed with the other commit.
