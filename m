From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 08:48:30 +0000
Message-ID: <311836.rc1601221967@nixpkgs.nixlore.dev>
In-Reply-To: <311836.r2057320951@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.r2057320951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601221967
X-GitHub-Login: alyssais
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

Is this a promise to submit a PR to staging making it unconditional as soon as this is merged to staging?
