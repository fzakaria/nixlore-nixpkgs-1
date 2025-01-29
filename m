From: "TotalTaxAmount" <TotalTaxAmount@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: c2rust
Date: Wed, 29 Jan 2025 22:24:32 +0000
Message-ID: <377769.c2623013942@nixpkgs.nixlore.dev>
In-Reply-To: <377769@nixpkgs.nixlore.dev>
References: <377769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377769#issuecomment-2623013942
X-GitHub-Login: TotalTaxAmount
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> 
> On my side have try that :
> 
> ```
> {
>   lib,
>   rustPlatform,
>   fetchFromGitHub,
>   python3,
>   cmake,
>   llvmPackages_14,
>   openssl,
>   pkg-config,
>   libxml2,
>   zlib,
> }:
> 
> rustPlatform.buildRustPackage rec {
>   pname = "c2rust";
>   version = "0.19.0";
> 
>   src = fetchFromGitHub {
>     owner = "immunant";
>     repo = pname;
>     tag = "v${version}";
>     hash = "sha256-WB+8gSr6utEuNzQthBO6ESMZ67AlpM5+1/PQ4VVB1Fc=";
>   };
> 
>   useFetchCargoVendor = true;
>   cargoHash = "sha256-v55jGsD9un5QO9tNDWAp1nQ7pdAVk3eLi0hGaD1X0dE=";
> 
>   nativeBuildInputs = [
>     cmake
>     pkg-config
>     python3
>     llvmPackages_14.llvm
>     llvmPackages_14.clang
>     llvmPackages_14.clang-unwrapped
>   ];
> 
>   buildInputs = [
>     openssl
>     llvmPackages_14.libclang
>     llvmPackages_14.llvm
>     libxml2
>     zlib
>   ];
> 
>   LLVM_LIB_DIR = "${llvmPackages_14.llvm}/lib";
>   LIBCLANG_PATH = "${llvmPackages_14.libclang.lib}/lib";
>   LLVM_CONFIG_PATH = "${llvmPackages_14.llvm}/bin/llvm-config";
>   LLVM_SYS_140_PREFIX = llvmPackages_14.llvm;
> 
>   BINDGEN_EXTRA_CLANG_ARGS = "-isystem ${llvmPackages_14.clang.cc}/resource-root/include";
>   CXXFLAGS = "-I${llvmPackages_14.clang.cc}/include/c++/v1";
> 
>   meta = {
>     description = "C to Rust translation, refactoring, and cross-checking tools";
>     homepage = "https://github.com/immunant/c2rust";
>     license = with lib.licenses; [
>       bsd3
>       asl20
>       mit
>     ];
>     maintainers = with lib.maintainers; [ liberodark ];
>     platforms = lib.platforms.linux;
>   };
> }
> ```

Does this work for you? It didnt build for me
