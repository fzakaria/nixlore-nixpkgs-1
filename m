From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 18:13:36 +0000
Message-ID: <307184.rc1582265985@nixpkgs.nixlore.dev>
In-Reply-To: <307184.rc1582253368@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.rc1582253368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1582265985
X-GitHub-Login: pwaller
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

I'm not sure I have a good answer to this because I'm how to get a system/configuration where cxxabi is non-null.

There is a null check immediately above which conditionally sets `$libcxxabi` which is tested for below. I hope that answers what you're thinking about.

If not, I wonder if you're thinking about the possibility of cxxabi being passed when llvm>=16; in this case, we're relying on (presumably non-existent or buggy) behaviour of `LIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY` in the presence of other libcxxabis. For this, I'm not sure what to suggest. My preference would be to defer that to a future pull request since if it is broken after this PR, it would have been broken before as well.

I'm happy to try and help fix that case also later, but I'd need some other input, such as, how do I get a system with libcxx and cxxabi != null?
