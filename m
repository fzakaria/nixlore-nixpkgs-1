From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 17:37:36 +0000
Message-ID: <311836.rc1602019820@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1600918008@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1600918008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1602019820
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/default.nix b/pkgs/development/compilers/llvm/17/default.nix
> @@ -150,6 +150,9 @@ in let
>            src = ../common/clang/clang-at-least-16-LLVMgold-path.patch;
>            libllvmLibdir = "${tools.libllvm.lib}/lib";
>          })
> +      ] ++ lib.optionals stdenv.targetPlatform.isOpenBSD [
> +        # TODO make unconditional
> +        ../common/clang/openbsd-no-assume-path-exists.patch

https://github.com/llvm/llvm-project/pull/92293 is a backport PR (that unlike the original I cannot merge). We can cherry-pick instead for extra precision for LLVM 18.
