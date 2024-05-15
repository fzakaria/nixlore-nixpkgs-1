From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 08:50:20 +0000
Message-ID: <311836.rc1601224723@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.ad6fa01c066f@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.ad6fa01c066f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601224723
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -149,7 +150,9 @@ stdenv.mkDerivation ({
>      ln -s $out/lib/*/clang_rt.crtbegin_shared-*.o $out/lib/crtbeginS.o
>      ln -s $out/lib/*/clang_rt.crtend_shared-*.o $out/lib/crtendS.o
>    '' + lib.optionalString doFakeLibgcc ''
> -     ln -s $out/lib/freebsd/libclang_rt.builtins-*.a $out/lib/libgcc.a
> +     ln -s $out/lib/*/libclang_rt.builtins-*.a $out/lib/libgcc.a
> +  '' + lib.optionalString forceLinkCompilerRt ''
> +     ln -s $out/lib/*/libclang_rt.builtins-*.a $out/lib/libcompiler_rt.a

Any idea why we need this?
