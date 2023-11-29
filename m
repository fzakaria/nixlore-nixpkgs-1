From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.afdko: fix build on clang
Date: Wed, 29 Nov 2023 01:41:03 +0000
Message-ID: <270651.rc1408612551@nixpkgs.nixlore.dev>
In-Reply-To: <270651.patch.fa1309bae91d@nixpkgs.nixlore.dev>
References: <270651@nixpkgs.nixlore.dev> <270651.patch.fa1309bae91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270651#discussion_r1408612551
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -64,6 +64,11 @@ buildPythonPackage rec {
>      ./use-dynamic-system-antlr4-runtime.patch
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang toString [
> +    "-Wno-error=incompatible-function-pointer-types"
> +    "-Wno-error=int-conversion"
> +  ];

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (toString [
    "-Wno-error=incompatible-function-pointer-types"
    "-Wno-error=int-conversion"
  ]);
```
