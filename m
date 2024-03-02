From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Sat, 02 Mar 2024 11:51:14 +0000
Message-ID: <292043.rc1509953181@nixpkgs.nixlore.dev>
In-Reply-To: <292043.rc1505853794@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev> <292043.rc1505853794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#discussion_r1509953181
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -1,75 +1,112 @@
> [...]
> -# https://reviews.llvm.org/rG1687f2bbe2e2aaa092f942d4a97d41fad43eedfb
> -, headersOnly ? false
>  }:
>  
>  let
>    basename = "libcxx";
> -in
> +  cxxabi = if stdenv.hostPlatform.isFreeBSD then libcxxrt else null;

ok -- i added back the ability to add an external cxxabi. freebsd build will now work with either libcxxrt or the builtin libcxxabi when `cxxabi` is null.

only real thing of interest is i am now symlinking in the external cxxabi so linking works properly.
```nix
  # libc++.so is a linker script which expands to multiple libraries,
  # libc++.so.1 and libc++abi.so or the external cxxabi. ld-wrapper doesn't
  # support linker scripts so the external cxxabi needs to be symlinked in
  postInstall = lib.optionalString (cxxabi != null) ''
    lndir ${lib.getDev cxxabi}/include ''${!outputDev}/include/c++/v1
    lndir ${lib.getLib cxxabi}/lib ''${!outputLib}/lib
  '';
```
