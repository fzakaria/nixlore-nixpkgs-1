From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensycl: add cudaSupport
Date: Thu, 27 Jun 2024 15:45:10 +0000
Message-ID: <322945.rc1657369318@nixpkgs.nixlore.dev>
In-Reply-To: <322945.patch.bb5765a95de3@nixpkgs.nixlore.dev>
References: <322945@nixpkgs.nixlore.dev> <322945.patch.bb5765a95de3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322945#discussion_r1657369318
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/opensycl/default.nix b/pkgs/development/compilers/opensycl/default.nix
> @@ -43,11 +50,17 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    # opensycl makes use of clangs internal headers. Its cmake does not successfully discover them automatically on nixos, so we supply the path manually
>    cmakeFlags = [
>      "-DCLANG_INCLUDE_PATH=${llvmPackages_15.libclang.dev}/include"
> +    (lib.cmakeBool "WITH_CUDA_BACKEND" cudaSupport)
> +    (lib.cmakeBool "WITH_ROCM_BACKEND" rocmSupport)
> +    (lib.cmakeBool "WITH_OPENCL_BACKEND" openclSupport)

Ah, just realized this doesn't exist before https://github.com/NixOS/nixpkgs/pull/295845
