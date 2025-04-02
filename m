From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libunwind: refactor
Date: Wed, 02 Apr 2025 15:13:14 +0000
Message-ID: <394778.rc2025054323@nixpkgs.nixlore.dev>
In-Reply-To: <394778.patch.a60260c8ad7f@nixpkgs.nixlore.dev>
References: <394778@nixpkgs.nixlore.dev> <394778.patch.a60260c8ad7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394778#discussion_r2025054323
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -71,10 +71,10 @@ stdenv.mkDerivation (rec {
>      ninja python3
>    ];
>  
> -  cmakeFlags = lib.optional (lib.versionAtLeast release_version "15") "-DLLVM_ENABLE_RUNTIMES=libunwind"
> -    ++ lib.optional (!enableShared) "-DLIBUNWIND_ENABLE_SHARED=OFF"
> +  cmakeFlags = lib.optional (lib.versionAtLeast release_version "15") (lib.cmakeFeature "LLVM_ENABLE_RUNTIMES" "libunwind")
> +    ++ [ (lib.cmakeBool "LIBUNWIND_ENABLE_SHARED" enableShared) ]

Shouldn't this go first, since it's unconditionally included?
