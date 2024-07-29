From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glslang: add dev and lib outputs to prevent cross comp issues
Date: Mon, 29 Jul 2024 08:59:18 +0000
Message-ID: <330065.rc1694856059@nixpkgs.nixlore.dev>
In-Reply-To: <330065.patch.9b7f1a391316@nixpkgs.nixlore.dev>
References: <330065@nixpkgs.nixlore.dev> <330065.patch.9b7f1a391316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330065#discussion_r1694856059
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/glslang/default.nix b/pkgs/development/compilers/glslang/default.nix
> @@ -33,13 +35,16 @@ stdenv.mkDerivation rec {
>  
>    # This is a dirty fix for lib/cmake/SPIRVTargets.cmake:51 which includes this directory
>    postInstall = ''
> -    mkdir $out/include/External
> +    mkdir -p $dev/lib $dev/include/External
> +
> +    mv $out/lib/pkgconfig $dev/lib/pkgconfig

`moveToOutput`
