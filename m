From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Sun, 26 May 2024 18:46:09 +0000
Message-ID: <311767.rc1615308599@nixpkgs.nixlore.dev>
In-Reply-To: <311767.rc1615260079@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev> <311767.rc1615260079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#discussion_r1615308599
X-GitHub-Login: rhelmot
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

This is not a bona fide optional dependency - freebsd libc provides xcrypt, and so it's just not needed on this platform. I don't think we can replace libxcrypt with libc at top-level, just because pretty much every (?) other package seems to want or at least be okay with the separate libxcrypt.
