From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Tue, 26 Mar 2024 05:48:15 +0000
Message-ID: <296284.c2019442119@nixpkgs.nixlore.dev>
In-Reply-To: <296284@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#issuecomment-2019442119
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I think that leaving libunwind as a separate component is a mistake as it is no longer supported. i think it should be combined into libcxx as it is coupled to libcxxabi i believe. have to look at this a little more tho.
> > 
> > 
> > I'll look into this tonight.
> 
> so i think standalone libunwind is fine libcxx just errors when `LIBCXXABI_USE_LLVM_UNWINDER=ON` using an external libunwind. we could try to just specify libunwind as the system unwinder, that's what we did with libcxxabi but resulted in using the wrong linker flags on darwin, but looking over the cmake files it seems less of an issue for libunwind.
> so the change in libcxx/default.nix would be.
> 
> ```diff
> diff --git a/pkgs/development/compilers/llvm/18/libcxx/default.nix b/pkgs/development/compilers/llvm/18/libcxx/default.nix
> index a865c27f4845..a071bcbf1e20 100644
> --- a/pkgs/development/compilers/llvm/18/libcxx/default.nix
> +++ b/pkgs/development/compilers/llvm/18/libcxx/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, llvm_meta
> -, monorepoSrc, runCommand, fetchpatch
> +, monorepoSrc, runCommand
>  , cmake, lndir, ninja, python3, fixDarwinDylibNames, version
>  , cxxabi ? if stdenv.hostPlatform.isFreeBSD then libcxxrt else null
>  , libcxxrt, libunwind
> @@ -19,10 +19,10 @@ let
>    # Note: useLLVM is likely false for Darwin but true under pkgsLLVM
>    useLLVM = stdenv.hostPlatform.useLLVM or false;
>  
> -  cxxabiCMakeFlags = lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [
> -    "-DLIBCXXABI_USE_LLVM_UNWINDER=ON"
> -  ] ++ lib.optionals (lib.versionAtLeast version "18" && !(useLLVM && !stdenv.hostPlatform.isWasm)) [
> +  cxxabiCMakeFlags = [
>      "-DLIBCXXABI_USE_LLVM_UNWINDER=OFF"
> +  ] ++ lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [
> +    "-DLIBCXXABI_ADDITIONAL_LIBRARIES=unwind"
>    ] ++ lib.optionals stdenv.hostPlatform.isWasm [
>      "-DLIBCXXABI_ENABLE_THREADS=OFF"
>      "-DLIBCXXABI_ENABLE_EXCEPTIONS=OFF"
> @@ -86,18 +86,6 @@ stdenv.mkDerivation rec {
>    patches = lib.optionals (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13") [
>      # https://github.com/llvm/llvm-project/issues/64226
>      ./0001-darwin-10.12-mbstate_t-fix.patch
> -  ] ++ lib.optionals (cxxabi == null && lib.versionAtLeast version "18") [
> -    # Allow building libcxxabi alone when using LLVM unwinder
> -    (fetchpatch {
> -      url = "https://github.com/llvm/llvm-project/commit/77610dd10454e87bb387040d2b51100a17ac5755.patch";
> -      revert = true;
> -      hash = "sha256-jFbC3vBY3nKfjknJ7UzaPyoy0iSYdD3+jUmOFeOaVcA=";
> -    })
> -    (fetchpatch {
> -      url = "https://github.com/llvm/llvm-project/commit/48e5b5ea92674ded69b998cf35724d9012c0f57d.patch";
> -      revert = true;
> -      hash = "sha256-WN63L4T3GxVozPZb6kx21AgNe4rwwSUOeeryIGsvQYY=";
> -    })
>    ];
>  
>    postPatch = ''
> ```

Alright, I've implemented this
