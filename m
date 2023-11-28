From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-server: fix build with clang 12+
Date: Tue, 28 Nov 2023 22:49:42 +0000
Message-ID: <270634.rc1408510753@nixpkgs.nixlore.dev>
In-Reply-To: <270634.patch.8347558cbad5@nixpkgs.nixlore.dev>
References: <270634@nixpkgs.nixlore.dev> <270634.patch.8347558cbad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270634#discussion_r1408510753
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/sonic-server/default.nix b/pkgs/servers/search/sonic-server/default.nix
> @@ -30,6 +30,11 @@ rustPlatform.buildRustPackage rec {
>      })
>    ];
>  
> +  # Work around https://github.com/NixOS/nixpkgs/issues/166205.
> +  env = lib.optionalAttrs stdenv.cc.isClang {
> +    NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
> +  };

stdenv.cc.isClang can be true while stdenv.cc.libxx is null so i've been using `(stdenv.cc.libcxx != null)` as the check.
```console
nix-repl> builtins.currentSystem
"x86_64-linux"
nix-repl> clang16Stdenv.cc.libcxx
null
nix-repl> clang16Stdenv.cc.isClang
true
```

also `NIX_LDFLAGS` will link `-lc++abi` into everything it builds, there seem to be various things getting built by cargo in this package so this could be undesirable.
