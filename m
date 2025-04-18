From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Fri, 18 Apr 2025 20:33:24 +0000
Message-ID: <398653.rc2051090731@nixpkgs.nixlore.dev>
In-Reply-To: <398653.patch.1d2a98cee9a4@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.patch.1d2a98cee9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2051090731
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

Who do we need this entire hack, doesn't cc-wrapper work?
