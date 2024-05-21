From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: 0.5.19 -> 0.5.20
Date: Tue, 21 May 2024 13:52:11 +0000
Message-ID: <312922.rc1608376104@nixpkgs.nixlore.dev>
In-Reply-To: <312922.rc1608326612@nixpkgs.nixlore.dev>
References: <312922@nixpkgs.nixlore.dev> <312922.rc1608326612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312922#discussion_r1608376104
X-GitHub-Login: sellout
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

Actually, I see [a bunch of derivations actually use `libexec`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20out%2Flibexec&type=code), but the Nixpkgs manual says [put them in `lib`](https://nixos.org/manual/nixpkgs/stable/#outputlib).
