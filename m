From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Thu, 15 Feb 2024 16:35:15 +0000
Message-ID: <280572.rc1491300331@nixpkgs.nixlore.dev>
In-Reply-To: <280572.patch.262ed9bd9043@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.patch.262ed9bd9043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1491300331
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
> @@ -358,6 +362,11 @@ in let
>      openmp = callPackage ./openmp {
>        inherit llvm_meta targetLlvm;
>      };
> +
> +    mlir = callPackage ./mlir {
> +      inherit llvm_meta buildLlvmTools;
> +    };
> +

Why is it in both sections? I don't think it should be in this one.
