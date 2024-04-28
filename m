From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 22:24:00 +0000
Message-ID: <307184.rc1582422356@nixpkgs.nixlore.dev>
In-Reply-To: <307184.rc1582253368@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.rc1582253368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1582422356
X-GitHub-Login: ghost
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

i agree that this needs the `cxxabi != null` check. if you're going to leave it out for some additional PR the hackery with `libcxxabi=xxx` can be removed and just `$out/lib/libc++abi.a` used instead.
