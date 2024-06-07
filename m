From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_13: init
Date: Fri, 07 Jun 2024 19:25:40 +0000
Message-ID: <317861.rc1631609124@nixpkgs.nixlore.dev>
In-Reply-To: <317861.patch.55fcb63b2c3c@nixpkgs.nixlore.dev>
References: <317861@nixpkgs.nixlore.dev> <317861.patch.55fcb63b2c3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317861#discussion_r1631609124
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.13/default.nix b/pkgs/development/compilers/zig/0.13/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +    mkdir -p codedir cache-root/tmp
> +    ln -s ../../../doc cache-root/tmp/doc
> +
> +    for file in ../doc/langref/*.zig; do
> +      stage3/bin/zig run ../tools/doctest.zig -- --zig $PWD/stage3/bin/zig --cache-root cache-root -i "$file" -o "codedir/$(basename "$file" | rev | sed 's/giz./tuo./' | rev)"
> +    done
> +
> +    stage3/bin/zig run ../tools/docgen.zig -- --code-dir codedir ../doc/langref.html.in langref.html

why have you done this? `zig build` already builds the langref.

it's not wise to duplicate the upstream's build logic in shell scripts in the nix package.
