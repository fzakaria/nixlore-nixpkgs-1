From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: set NIX_LDFLAGS at the top level
Date: Sun, 12 Nov 2023 06:31:04 +0000
Message-ID: <266878.rc1390341093@nixpkgs.nixlore.dev>
In-Reply-To: <266878.rc1390256966@nixpkgs.nixlore.dev>
References: <266878@nixpkgs.nixlore.dev> <266878.rc1390256966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266878#discussion_r1390341093
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -816,7 +816,14 @@ stdenv.mkDerivation ({
>  # Works around https://github.com/NixOS/nixpkgs/issues/166205.
>  # This can be dropped once a fix has been committed to cc-wrapper.
>  // lib.optionalAttrs (stdenv.cc.isClang && stdenv.cc.libcxx != null) {
> -  env.NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
> +  env = (
> +    let
> +      args_env = args.env or { };

I’d wanted to rebuild Cachix to confirm rebuilds, but it’s taking a while to get there, so I fixed and force-pushed. I left it at the end since that keeps the diff small and lets it remain separated for the clang/libc++ case.
