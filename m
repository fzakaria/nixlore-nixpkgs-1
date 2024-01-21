From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] llvmPackages_{[12, 17] + git}.libcxx: re-export libcxxabi new, delete, exceptions
Date: Sun, 21 Jan 2024 22:38:55 +0000
Message-ID: <282624.rc1461182955@nixpkgs.nixlore.dev>
In-Reply-To: <282624.rc1461015652@nixpkgs.nixlore.dev>
References: <282624@nixpkgs.nixlore.dev> <282624.rc1461015652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282624#discussion_r1461182955
X-GitHub-Login: ghost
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

> Does only Darwin need this, or is it also needed by other platforms using libc++ (such as `pkgsLLVM` or FreeBSD)?

I haven't tried pkgsLLVM or FreeBSD but we should provide whatever experience the provided system tools do. i've read that they still require libc++abi but random internet sources are not reliable. however, if they are true just fixing this for darwin seems sufficient as that will provide the same development / build experience using nixpkgs tools or the system tools.
