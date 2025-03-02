From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: add cryptsetup support
Date: Sun, 02 Mar 2025 07:22:54 +0000
Message-ID: <386257.rc1976558430@nixpkgs.nixlore.dev>
In-Reply-To: <386257.rc1976551532@nixpkgs.nixlore.dev>
References: <386257@nixpkgs.nixlore.dev> <386257.rc1976551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386257#discussion_r1976558430
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -113,17 +128,21 @@ stdenv.mkDerivation rec {
> [...]
>  
>    buildInputs =
>      [
>        zlib
>        libxcrypt
>        sqlite
>      ]
> +    ++ lib.optionals (cryptsetupSupport == true) [ cryptsetup ]

All the surrounding lines were using `optionals` so stuck with that.
