From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Sun, 29 Sep 2024 15:16:36 +0000
Message-ID: <331011.rc1780068193@nixpkgs.nixlore.dev>
In-Reply-To: <331011.rc1780012189@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev> <331011.rc1780012189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#discussion_r1780068193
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

https://github.com/NixOS/nixpkgs/pull/331011/commits/7a14c5455ed34d37f33a62e8ae5a15c10a5bf6c7
