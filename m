From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Thu, 17 Apr 2025 11:56:34 +0000
Message-ID: <398653.rc2048795414@nixpkgs.nixlore.dev>
In-Reply-To: <398653.rc2044884073@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.rc2044884073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2048795414
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
> @@ -71,13 +72,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ocl-icd
>      spirv-tools
>      spirv-llvm-translator
>    ];
>  
>    passthru.updateScript = nix-update-script { };
>  
> +  setupHook = ./setup-hook.sh;

If A package require B package as its buildInputs/propagatedBuildInputs.
setupHook in package B will be run before building package A.

you can valid this by `nix develop github:qbisi/nixpkgs/pyopencl#python312Packages.pyopencl`
and you can see the shell function setupOpenclCheck is defined in the develop shell environment.

As a contrast `nix develop github:qbisi/nixpkgs/pyopencl#pocl` does not provide the setupOpenclCheck defined in setup-hook.sh.
