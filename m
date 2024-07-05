From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: darwin support
Date: Fri, 05 Jul 2024 18:14:52 +0000
Message-ID: <324673.rc1667041481@nixpkgs.nixlore.dev>
In-Reply-To: <324673.rc1666170628@nixpkgs.nixlore.dev>
References: <324673@nixpkgs.nixlore.dev> <324673.rc1666170628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324673#discussion_r1667041481
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
> @@ -46,16 +48,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "--prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpcap ]}"
>    ];
>  
> +  installPhase = lib.optionalString stdenv.isDarwin ''
> +    runHook preInstall
> +    mkdir -p $out/Applications
> +    cp -r melonDS.app $out/Applications/

> Does it make any difference?

yes; it should be faster and not cause duplication of what's basically all of $out. 

> This is not as if we are dealing with embedded DS...

does that mean we should just slow down builds and take up space for no reason? i don't understand your point here. there isn't any reason `cp` should be preferred here
