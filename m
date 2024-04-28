From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 17:42:30 +0000
Message-ID: <307184.rc1582253368@nixpkgs.nixlore.dev>
In-Reply-To: <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1582253368
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -123,9 +129,28 @@ stdenv.mkDerivation (rec {
> [...]
> -  postInstall = lib.optionalString (cxxabi != null) ''
> +  postInstall = ''
> +    libcxxabi=$out/lib/libc++abi.a
> +  '' + lib.optionalString (cxxabi != null) ''
>      lndir ${lib.getDev cxxabi}/include $dev/include/c++/v1
>      lndir ${lib.getLib cxxabi}/lib $out/lib
> +    libcxxabi=$out/lib/lib${cxxabi.libName}.a
> +  '' + lib.optionalString (!lib.versionAtLeast release_version "16") ''

Why doesn't this also check for `cxxabi == null`?
