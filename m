From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Sun, 26 May 2024 16:19:11 +0000
Message-ID: <311767.rc1615259025@nixpkgs.nixlore.dev>
In-Reply-To: <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev> <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#discussion_r1615259025
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -445,7 +449,11 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>      "LDFLAGS=-static"
>    ];
>  
> -  preConfigure = optionalString (pythonOlder "3.12") ''
> +  preConfigure = ''
> +    # Attempt to purify some of the host info collection
> +    sed -E -i -e 's/uname -r/echo/g' -e 's/uname -n/echo nixpkgs/g' config.guess
> +    sed -E -i -e 's/uname -r/echo/g' -e 's/uname -n/echo nixpkgs/g' configure

Can we use `updateAutotoolsGnuConfigScriptsHook` per the other PR? (or does it already do that in there?)
