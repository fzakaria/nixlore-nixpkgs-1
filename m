From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17.clangUseLLVM: apply omitted #220520
Date: Wed, 27 Mar 2024 20:33:22 +0000
Message-ID: <295358.rc1541992692@nixpkgs.nixlore.dev>
In-Reply-To: <295358.rc1521847721@nixpkgs.nixlore.dev>
References: <295358@nixpkgs.nixlore.dev> <295358.rc1521847721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295358#discussion_r1541992692
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
> @@ -215,6 +215,7 @@ in let
>            (!stdenv.targetPlatform.isWasm && stdenv.targetPlatform.useLLVM or false)
>            "-lunwind"
>          ++ lib.optional stdenv.targetPlatform.isWasm "-fno-exceptions";
> +      nixSupport.cc-ldflags = lib.optionals (!stdenv.targetPlatform.isWasm) [ "-L${targetLlvmLibraries.libunwind}/lib" ];

unneeded as  clangUseLLVM is only used when `stdenv.targetPlatform.useLLVM` is true.
