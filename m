From: "SMFloris" <SMFloris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: unstable-2021-07-30 -> 0.5.5
Date: Sat, 13 Apr 2024 06:20:02 +0000
Message-ID: <271534.rc1563750246@nixpkgs.nixlore.dev>
In-Reply-To: <271534.rc1559857967@nixpkgs.nixlore.dev>
References: <271534@nixpkgs.nixlore.dev> <271534.rc1559857967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271534#discussion_r1563750246
X-GitHub-Login: SMFloris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -37,6 +46,15 @@ llvmPackages.stdenv.mkDerivation rec {
>      cp -r lib $out
>    '';
>  
> +  patches = [
> +    ./add_ldd_link.patch

Update: Took a dive and researched this more as I thought that there might be something more here. 

The question is whether or not we actually need the patch/modify the CMakeLists regarding the lib paths and why.

On the upstream side, the intent is that only the libs that are compiled with a certain llvm version are supposed to be used. i.e. use only the lib*lld.so compiled with and for use for llvm 16. This is a valid thing to do, rather than rely on CMake finding them from its search path.

On Nix side, in the `LLVM_LIBRARY_DIRS` cmake variable you only have `/nix/store/...-llvm-16.0.6/lib` dir, which is valid from a Nix standpoint. Distros such as Ubuntu/Debian, put the libs in the `/usr/lib/lib-llvm16` dir (i.e. [Debian liblld14 filelist](https://packages.debian.org/sid/amd64/liblld-14/filelist) ), because LLVM's cmake file makes use of [GNUInstallDirs](https://cmake.org/cmake/help/latest/module/GNUInstallDirs.html) and it puts them inside `/usr/lib/lib${LLVM_TARGET_PREFIX}`. Whereas on Nix we put them inside  `${CMAKE_INSTALL_LIB_DIR}/${LLVM_TARGET_PREFIX}` because we patch all llvm projects as such. This is why, on nix the `LLVM_LIBRARY_DIRS` variable is inadequate if you wish to target for example a lld lib.

This does seem to be fixable in an elegant way in LLVM by making `find_package(LLD)` set a `LLD_LIBRARY_DIR`, for example. But I wouldn't count on this to be a viable way.

So all in all, we need to modify the CMakeLists file for now. I replaced with a substituteInPlace for brevity so we can do without the patch file. On the upstream side I will make a PR so that we can have a CMake option for this, but in the meantime this should be ok.
