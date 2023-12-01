From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x264: fix runtime crash due to llvm-strip args
Date: Fri, 01 Dec 2023 17:23:11 +0000
Message-ID: <271459.rc1412386714@nixpkgs.nixlore.dev>
In-Reply-To: <271459.rc1412341122@nixpkgs.nixlore.dev>
References: <271459@nixpkgs.nixlore.dev> <271459.rc1412341122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271459#discussion_r1412386714
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x264/default.nix b/pkgs/development/libraries/x264/default.nix
> @@ -28,6 +28,10 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs .
> +  ''
> +  # Darwin uses `llvm-strip`, which results in a crash at runtime in assembly-based routines when `-x` is specified.
> +  + lib.optionalString stdenv.isDarwin ''

clangStdenv uses GNU Binutils on Linux. It would need to be `stdenv.cc.bintools.isLLVM` to check for LLVM, but that won’t be true on Darwin (where it’s neither), so you’d still also need `stdenv.isDarwin`.

I tried building pkgsLLVM.ffmpeg on Linux from the 23.11 release branch, but it failed building Berkeley DB, so I don’t know whether it would pass the test. However, I do know cctools is more conservative than LLVM.

I assume there’s something about the way the assembly is written that breaks on Mach-O when `llvm-strip -x` is run. My initial fix used `strip` from cctools, and that worked as well. I only tried this approach after that since it worked with rav1e and allows Darwin to avoid a dependency on cctools when it doesn’t need it.
