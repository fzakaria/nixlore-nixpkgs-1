From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: fix tests + minimize set of cloned submodules
Date: Wed, 12 Mar 2025 23:07:44 +0000
Message-ID: <374694.rc1992412953@nixpkgs.nixlore.dev>
In-Reply-To: <374694.rc1992376823@nixpkgs.nixlore.dev>
References: <374694@nixpkgs.nixlore.dev> <374694.rc1992376823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374694#discussion_r1992412953
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -2,31 +2,58 @@
> [...]
> +        External/drm-headers \
> +        External/jemalloc \
> +        External/jemalloc_glibc \
> +        External/robin-map \
> +        External/vixl \
> +        Source/Common/cpp-optparse \
> +        External/Catch2 \
> +        External/xbyak

That is the long term goal, here is the upstream issue tracking this: https://github.com/FEX-Emu/FEX/issues/2996

This PR is a move into this direction, by eliminating the `External/fmt` and `External/xxhash` submodules, and using our own libraries instead.

I believe `catch2` should also be an easy win, and I do plan on looking into swapping it for our own package in a follow up PR. (But I don't want to scope creep this PR further, it's already large enough.)
