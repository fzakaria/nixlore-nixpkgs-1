From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 16:39:50 +0000
Message-ID: <317861.rc1631458427@nixpkgs.nixlore.dev>
In-Reply-To: <317861.rc1631444144@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev> <317861.rc1631444144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#discussion_r1631458427
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/default.nix b/pkgs/development/compilers/zig/0.13/default.nix
> @@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      for file in ../doc/langref/*.zig; do
>        stage3/bin/zig run ../tools/doctest.zig -- --zig $PWD/stage3/bin/zig --cache-root cache-root -i "$file" -o "codedir/$(basename "$file").out"
> +      cp "$file" codedir/

Looking through the errors on Ofborg, it seems I mixed up the docgen needing a file called `hello.out` but I thought it was `hello.zig`. I made an adjustment with how `doctest` is called so this should work now. I also squashed the commit.
