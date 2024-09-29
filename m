From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sun, 29 Sep 2024 15:05:48 +0000
Message-ID: <331011.rc1780066195@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1780012189@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1780012189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1780066195
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/cc.nix b/pkgs/development/compilers/zig/cc.nix
> @@ -16,21 +18,61 @@ wrapCCWith {
> [...]
>              --run "export ZIG_GLOBAL_CACHE_DIR=\$(mktemp -d)"
>          done
>  
>          mv $out/bin/c++ $out/bin/clang++
>          mv $out/bin/cc $out/bin/clang
> +
> +        # Fake lib output needed
> +        mkdir -p $lib

Seems like it was dropped in the wrong commit. It's still here in the one that added it.
