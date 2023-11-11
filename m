From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: set NIX_LDFLAGS at the top level
Date: Sat, 11 Nov 2023 17:44:48 +0000
Message-ID: <266878.rc1390260115@nixpkgs.nixlore.dev>
In-Reply-To: <266878.rc1390256966@nixpkgs.nixlore.dev>
References: <266878@nixpkgs.nixlore.dev> <266878.rc1390256966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266878#discussion_r1390260115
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

I’ll revise and push an update when I have some bandwidth later today.
