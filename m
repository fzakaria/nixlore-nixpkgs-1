From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Wed, 15 May 2024 08:49:46 +0000
Message-ID: <311836.rc1601223846@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.d0b08ab5de26@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.d0b08ab5de26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1601223846
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -87,12 +87,6 @@ let
> [...]
>    cmakeFlags = [
>      "-DLLVM_ENABLE_RUNTIMES=${lib.concatStringsSep ";" runtimes}"
> -  ] ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [
> -    # libcxxabi's CMake looks as though it treats -nostdlib++ as implying -nostdlib,
> -    # but that does not appear to be the case for example when building
> -    # pkgsLLVM.libcxxabi (which uses clangNoCompilerRtWithLibc).
> -    "-DCMAKE_EXE_LINKER_FLAGS=-nostdlib"
> -    "-DCMAKE_SHARED_LINKER_FLAGS=-nostdlib"

Can this please be explained in the commit message rather than just a GitHub link that may disappear?
