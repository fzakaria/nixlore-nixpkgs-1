From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Sun, 26 May 2024 16:26:25 +0000
Message-ID: <311767.rc1615260079@nixpkgs.nixlore.dev>
In-Reply-To: <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev> <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#discussion_r1615260079
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -121,6 +121,9 @@ let
>      versionOlder
>    ;
>  
> +  # mixes libc and libxcrypt headers and libs and causes segfaults on importing crypt
> +  libxcrypt = if stdenv.hostPlatform.isFreeBSD then null else inputs.libxcrypt;

If this is an bona fide optional dependency, it would be more idiomatic to make a `withLibxcrypt ? libxcrypt != null && !stdenv.hostPlatform.isFreeBSD` flag, and change the logic to refer to that.
