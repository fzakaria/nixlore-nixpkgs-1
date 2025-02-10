From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Fix dependency cycle between `out` and `lib` outputs
Date: Mon, 10 Feb 2025 10:01:36 +0000
Message-ID: <380775.rc1948757580@nixpkgs.nixlore.dev>
In-Reply-To: <380775.patch.f5ff3cf76b18@nixpkgs.nixlore.dev>
References: <380775@nixpkgs.nixlore.dev> <380775.patch.f5ff3cf76b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380775#discussion_r1948757580
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
> @@ -127,20 +128,20 @@ stdenv.mkDerivation (rec {
> [...]
> +    if [ ! -e $out/${python3.sitePackages}/lldb/_lldb*.so ] ; then
>          echo "ERROR: python files not installed where expected!";
>          return 1;
>      fi
>    '' # Something lua is built on older versions but this file doesn't exist.
>    + lib.optionalString (lib.versionAtLeast release_version "14") ''
> -    if [ ! -e "''${!outputLib}/lib/lua/${lua5_3.luaversion}/lldb.so" ] ; then
> +    if [ ! -e "$out/lib/lua/${lua5_3.luaversion}/lldb.so" ] ; then

Why not leave these as is?  If there's no lib output, outputLib will be out.
