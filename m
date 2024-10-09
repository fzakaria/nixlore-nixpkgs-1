From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.compiler-rt: fix android prebuilt toolchain
Date: Wed, 09 Oct 2024 13:50:37 +0000
Message-ID: <347095.rc1793568644@nixpkgs.nixlore.dev>
In-Reply-To: <347095.rc1793045974@nixpkgs.nixlore.dev>
References: <347095@nixpkgs.nixlore.dev> <347095.rc1793045974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347095#discussion_r1793568644
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -990,6 +1005,8 @@ let
>          stdenv =
>            if stdenv.hostPlatform.isDarwin && stdenv.hostPlatform == stdenv.buildPlatform then
>              stdenv
> +          else if stdenv.targetPlatform.isAndroid then
> +            overrideCC stdenv buildLlvmTools.clangLibcNoRt
>            else
>              # TODO: make this branch unconditional next rebuild
>              overrideCC stdenv buildLlvmTools.clangNoLibcNoRt;

Could that be explained in a comment? Ideally with reference to where this distinction is made in the compiler-rt source code?
