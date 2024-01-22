From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] llvmPackages_{[12, 17] + git}.libcxx: re-export libcxxabi new, delete, exceptions
Date: Mon, 22 Jan 2024 01:00:14 +0000
Message-ID: <282624.rc1461248209@nixpkgs.nixlore.dev>
In-Reply-To: <282624.rc1461015652@nixpkgs.nixlore.dev>
References: <282624@nixpkgs.nixlore.dev> <282624.rc1461015652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282624#discussion_r1461248209
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -115,6 +116,9 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals (headersOnly) [
>        "-DCMAKE_C_COMPILER_WORKS=ON"
>        "-DCMAKE_CXX_COMPILER_WORKS=ON"
> +    ] ++ lib.optionals (!headersOnly && stdenv.hostPlatform.isDarwin) [
> +      "-DLIBCXXABI_REEXPORT_NEW_DELETE=${lib.getDev cxxabi}/share/${cxxabi.pname}/new-delete.exp"
> +      "-DLIBCXXABI_REEXPORT_EXCEPTIONS=${lib.getDev cxxabi}/share/${cxxabi.pname}/exceptions.exp"

My understanding is FreeBSD doesn’t use libc++abi for its ABI library. I don’t know what FreeBSD in nixpkgs does, but I assume it intends to use the same one (libcxxrt).

https://wiki.freebsd.org/NewC%2B%2BStack
