From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: reduce warning volume
Date: Sat, 11 May 2024 22:51:38 +0000
Message-ID: <310928.rc1597518206@nixpkgs.nixlore.dev>
In-Reply-To: <310928.patch.6664a7a23944@nixpkgs.nixlore.dev>
References: <310928@nixpkgs.nixlore.dev> <310928.patch.6664a7a23944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310928#discussion_r1597518206
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -98,7 +98,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    # error: argument unused during compilation: '-pie' [-Werror,-Wunused-command-line-argument]
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isMusl "-Wno-unused-command-line-argument";
> +  env.NIX_CFLAGS_COMPILE = toString (lib.optional stdenv.hostPlatform.isMusl "-Wno-unused-command-line-argument"
> +    ++ lib.optional stdenv.isDarwin "-Wno-cast-function-type-strict");

nit: use `stdenv.cc.isClang` as this seems related to compiler not the OS.
