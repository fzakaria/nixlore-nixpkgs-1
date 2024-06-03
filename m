From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llvmPackages_{12,13,14,15,16,17,18,git}.libclang: Build libclang.a
Date: Mon, 03 Jun 2024 04:10:49 +0000
Message-ID: <316785.rc1623762132@nixpkgs.nixlore.dev>
In-Reply-To: <316785.r2092754861@nixpkgs.nixlore.dev>
References: <316785@nixpkgs.nixlore.dev> <316785.r2092754861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316785#discussion_r1623762132
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
> @@ -69,7 +69,9 @@ let
>        # `clang-pseudo-gen`: https://github.com/llvm/llvm-project/commit/cd2292ef824591cc34cc299910a3098545c840c7
>        "-DCLANG_TIDY_CONFUSABLE_CHARS_GEN=${buildLlvmTools.libclang.dev}/bin/clang-tidy-confusable-chars-gen"
>        "-DCLANG_PSEUDO_GEN=${buildLlvmTools.libclang.dev}/bin/clang-pseudo-gen"
> -    ]);
> +    ]) ++ [

Needs a `lib.optional (stdenv.hostPlatform.isStatic)`
