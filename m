From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Mon, 27 May 2024 14:25:30 +0000
Message-ID: <311767.rc1616124592@nixpkgs.nixlore.dev>
In-Reply-To: <311767.rc1615260079@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev> <311767.rc1615260079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#discussion_r1616124592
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

OK, fair enough!
