From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 06:07:15 +0000
Message-ID: <311836.rc1600993134@nixpkgs.nixlore.dev>
In-Reply-To: <311836.rc1600918008@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.rc1600918008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1600993134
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

@RossComputerGuy I suppose maybe when they are merged to master, we can backport to at least 18 and switch to using that for this?
