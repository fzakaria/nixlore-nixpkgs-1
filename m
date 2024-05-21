From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 0.5.19 -> 0.5.20
Date: Tue, 21 May 2024 14:05:43 +0000
Message-ID: <312922.rc1608399174@nixpkgs.nixlore.dev>
In-Reply-To: <312922.rc1608326612@nixpkgs.nixlore.dev>
References: <312922@nixpkgs.nixlore.dev> <312922.rc1608326612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312922#discussion_r1608399174
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/unison/default.nix b/pkgs/development/compilers/unison/default.nix
> @@ -31,14 +33,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ++ lib.optional (!stdenv.isDarwin) autoPatchelfHook;
> -  buildInputs = lib.optionals (!stdenv.isDarwin) [ ncurses6 zlib gmp ];
> +  buildInputs = lib.optionals (!stdenv.isDarwin) [ gmp ncurses6 zlib ];
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    mv ucm $out/bin
> +    mv runtime $out/runtime

However, I won't split the output paths, and keep everything under `out`.
