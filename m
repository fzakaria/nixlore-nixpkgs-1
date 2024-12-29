From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wipe: fix build
Date: Sun, 29 Dec 2024 03:58:03 +0000
Message-ID: <368686.rc1899057523@nixpkgs.nixlore.dev>
In-Reply-To: <368686.rc1899045836@nixpkgs.nixlore.dev>
References: <368686@nixpkgs.nixlore.dev> <368686.rc1899045836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368686#discussion_r1899057523
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wipe/package.nix b/pkgs/by-name/wi/wipe/package.nix
> @@ -13,6 +14,11 @@ stdenv.mkDerivation rec {
>      sha256 = "180snqvh6k6il6prb19fncflf2jcvkihlb4w84sbndcv1wvicfa6";
>    };
>  
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  # ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";

Thanks for all the help :)
