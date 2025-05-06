From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freewheeling: fix build
Date: Tue, 06 May 2025 15:19:05 +0000
Message-ID: <404620.rc2075710266@nixpkgs.nixlore.dev>
In-Reply-To: <404620.patch.296779eaedc8@nixpkgs.nixlore.dev>
References: <404620@nixpkgs.nixlore.dev> <404620.patch.296779eaedc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404620#discussion_r2075710266
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freewheeling/package.nix b/pkgs/by-name/fr/freewheeling/package.nix
> @@ -54,20 +47,11 @@ stdenv.mkDerivation rec {
> [...]
> -      SDL_ttf
> -      SDL_gfx
> -    ]
> -    ++ [ "-I${libxml2.dev}/include/libxml2" ]
> -  );
>  
> -  hardeningDisable = [ "format" ];
> +  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev libxml2}/include/libxml2";

This dependency is not solved by `pkg-config`?
