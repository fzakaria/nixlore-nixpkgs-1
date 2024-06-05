From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Wed, 05 Jun 2024 10:52:24 +0000
Message-ID: <289690.rc1627505803@nixpkgs.nixlore.dev>
In-Reply-To: <289690.rc1623427698@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.rc1623427698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1627505803
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/4.13a.nix b/pkgs/development/tools/misc/texinfo/4.13a.nix
> @@ -12,12 +19,14 @@ stdenv.mkDerivation rec {
>    buildInputs = [ ncurses ];
>    nativeBuildInputs = [ xz ];
>  
> -  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isClang [
> -    "-Wno-error=implicit-function-declaration"
> -  ]);
> +  env.NIX_CFLAGS_COMPILE = toString (
> +    lib.optionals stdenv.cc.isClang [ "-Wno-error=implicit-function-declaration" ]

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#code-conventions
