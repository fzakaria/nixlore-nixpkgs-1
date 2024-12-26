From: "mastoca" <mastoca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.1 -> 0.5.4
Date: Thu, 26 Dec 2024 15:38:03 +0000
Message-ID: <365718.rc1897986252@nixpkgs.nixlore.dev>
In-Reply-To: <365718.rc1897404478@nixpkgs.nixlore.dev>
References: <365718@nixpkgs.nixlore.dev> <365718.rc1897404478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365718#discussion_r1897986252
X-GitHub-Login: mastoca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -191,20 +187,13 @@ goBuild {
> [...]
>  
> -  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> -    # copy libggml_*.so and runners into lib
> -    # https://github.com/ollama/ollama/blob/v0.4.4/llama/make/gpu.make#L90
> -    mkdir -p $out/lib
> -    cp -r dist/*/lib/* $out/lib/
> -  '';
> -

PostInstall is still needed and should not be removed.

I'm getting an error for rocm.
```
       > [29/322] Building CXX object libc/src/__support/StringUtil/CMakeFiles/libc.src.__support.Stri…
┃        > [30/322] Building CXX object libc/src/__support/File/CMakeFiles/libc.src.__support.File.file.…
┃        > [31/322] Building CXX object libc/test/UnitTest/CMakeFiles/LibcUnitTest.dir/LibcTest.cpp.o
┃        > FAILED: libc/test/UnitTest/CMakeFiles/LibcUnitTest.dir/LibcTest.cpp.o
┃        > /nix/store/7sqn5142gh5asri8aqxvsvib9ii37fyq-rocm-llvm-clang-unwrapped-wrapper-6.0.2/bin/clang…
┃        > /build/source/libc/test/UnitTest/LibcTest.cpp:16:10: fatal error: 'cassert' file not found
┃        > #include <cassert>
┃        >          ^~~~~~~~~
┃        > 1 error generated.
┃        > [32/322] Building CXX object libc/test/UnitTest/CMakeFiles/TestLogger.dir/TestLogger.cpp.o
┃        > ninja: build stopped: subcommand failed.
┃ 
```
not sure if this https://github.com/ollama/ollama/issues/7392 is related.
