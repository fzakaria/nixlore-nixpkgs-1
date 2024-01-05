From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{15,16,17,git}.libcxx: use LIBCXX_CXX_ABI=libcxxabi link flags on darwin
Date: Fri, 05 Jan 2024 15:43:37 +0000
Message-ID: <278945.rc1443027641@nixpkgs.nixlore.dev>
In-Reply-To: <278945.patch.7b6254740902@nixpkgs.nixlore.dev>
References: <278945@nixpkgs.nixlore.dev> <278945.patch.7b6254740902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278945#discussion_r1443027641
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
> @@ -70,6 +70,7 @@ stdenv.mkDerivation rec {
>      "-DLLVM_ENABLE_RUNTIMES=libcxx"
>      "-DLIBCXX_CXX_ABI=${if headersOnly then "none" else libcxx_cxx_abi_opt}"
>    ] ++ lib.optional (!headersOnly && cxxabi.libName == "c++abi") "-DLIBCXX_CXX_ABI_INCLUDE_PATHS=${cxxabi.dev}/include/c++/v1"
> +    ++ lib.optional stdenv.hostPlatform.isDarwin "-DLIBCXX_OSX_REEXPORT_LIBCXXABI_SYMBOLS=ON"

Should probably be also applied to the "git" version.
