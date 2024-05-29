From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Wed, 29 May 2024 02:11:11 +0000
Message-ID: <315251.rc1618083651@nixpkgs.nixlore.dev>
In-Reply-To: <315251.rc1618063510@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.rc1618063510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1618083651
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -49,9 +49,12 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Tries to link test binaries binaries dynamically and fails
> +  # static: Tries to link test binaries binaries dynamically and fails
> +  # llvm: Tries linking with an undefined symbol and fails.
>    doCheck = !stdenv.hostPlatform.isStatic;
>  
> +  checkFlags = lib.optional (stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17") "LDFLAGS=-lc++";
> +

so created jemalloc2 which is just HEAD from https://github.com/jemalloc/jemalloc with pkgsLLVM and it doesn't require any changes and is linking to `libc++`
```console
$ nix-build -A pkgsLLVM.jemalloc2
[...]
$ patchelf --print-needed result/lib/libjemalloc.so
libm.so.6
libunwind.so.1
libc++.so.1
libc++abi.so.1
libpthread.so.0
libc.so.6
```

so i guess either find the change that introduces the fix and patch or add `LDFLAGS` to configureFlags conditionally with a note that it can be removed on update.

with `LDFLAGS` added to `configureFlags` it will not be required for `checkFlags`.



> > the condition doesn't seem correct as it should be something like `libcxx.isLLVM` i think.
> 
> Strange, `libcxx.isLLVM` and `pkgsLLVM.libcxx.isLLVM` are true. I think the check was fine before but without the version check.

ah, ok, then perhaps `stdenv.cc.libcxx.isLLVM or false` is the correct flag. as we don't want to set the flag when using clangStdenv as that doesn't use libcxx.
