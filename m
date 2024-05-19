From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shibboleth-sp: fix build on darwin
Date: Sun, 19 May 2024 06:34:38 +0000
Message-ID: <312686.rc1605958774@nixpkgs.nixlore.dev>
In-Reply-To: <312686.rc1605911288@nixpkgs.nixlore.dev>
References: <312686@nixpkgs.nixlore.dev> <312686.rc1605911288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312686#discussion_r1605958774
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/shibboleth-sp/default.nix b/pkgs/development/libraries/shibboleth-sp/default.nix
> @@ -20,7 +24,7 @@ stdenv.mkDerivation rec {
>      "--with-fastcgi"
>    ];
>  
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString (!stdenv.isDarwin) "-std=c++14";
> +  env.NIX_CFLAGS_COMPILE = if stdenv.isDarwin then "-D_LIBCPP_ENABLE_CXX17_REMOVED_AUTO_PTR" else "-std=c++14";

@wegank , I've thought so as well, but it seems not to work on darwin. More specifically, `configure` fails early with:

```
checking whether the C compiler works... no
configure: error: in '/private/tmp/nix-build-shibboleth-sp-3.0.4.1.drv-0/cpp-sp':
configure: error: C compiler cannot create executables
See 'config.log' for more details
```
