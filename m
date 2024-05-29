From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix linking against libc++ with lld
Date: Wed, 29 May 2024 01:41:15 +0000
Message-ID: <315251.rc1618063510@nixpkgs.nixlore.dev>
In-Reply-To: <315251.patch.6d9f4caa6505@nixpkgs.nixlore.dev>
References: <315251@nixpkgs.nixlore.dev> <315251.patch.6d9f4caa6505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315251#discussion_r1618063510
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

so this is not restricted to LLVM17+ as it is an issue for all LLVMs nor does it seem to  be related to lld. the condition doesn't seem correct as it should be something like `libcxx.isLLVM` i think. but i think the underlying issue is that libjemalloc.so is not linking to `libc++.so`.

when built with gcc toolchain, there is a c++ lib linked in but this is not the case with pkgsLLVM

eg:
```console
$ nix-build -A jemalloc
[...]
$ patchelf --print-needed result/lib/libjemalloc.so
libm.so.6
libstdc++.so.6
libgcc_s.so.1
libpthread.so.0
libc.so.6
$ nix-build --expr 'with import ./. {}; pkgsLLVM.jemalloc.overrideAttrs { doCheck = false; }'
[...]
$ patchelf --print-needed result/lib/libjemalloc.so
libm.so.6
libunwind.so.1
libpthread.so.0
libc.so.6
```

so libjemalloc.so when built with pkgsLLVM is not adding `libc++.so`, but one can look at the undefined symbols, `nm -u result/lib/libjemalloc.so` and see that there are undefined symbols that are defined in `libc++.so`. so while checkFlags works, it seems something is off with the build. as noted before, adding `LDFLAGS=-lc++` conditionally to configureFlags would work it is curious why it is not added in the first place.
