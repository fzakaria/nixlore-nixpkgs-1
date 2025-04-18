From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Fri, 18 Apr 2025 21:49:06 +0000
Message-ID: <398653.rc2051160871@nixpkgs.nixlore.dev>
In-Reply-To: <398653.rc2051090731@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.rc2051090731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2051160871
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
> @@ -23,18 +23,22 @@ let
> [...]
> -      BASENAME=$(basename "$F")
> -      rm -f $out/bin/$BASENAME
> -      makeWrapper ${clang}/bin/$BASENAME $out/bin/$BASENAME \
> -        --add-flags "-L$LIBGCC_DIR" \
> -        --add-flags "-L${lib.getLib stdenv.cc.cc}/lib"
> -    done
> -  '';
> +  clangWrapped =

I investigated a bit: pocl calls libclang directly, not through cc wrapper, that's why it's not working. There is an envvar `POCL_ARGS_CLANG` that can be used to prepend additional flags, but parsing of this envvar appears to be broken.
