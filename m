From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 07 Jul 2024 09:42:15 +0000
Message-ID: <294504.rc1667655516@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1650607896@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1650607896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1667655516
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -125,70 +165,57 @@ let
> [...]
> -          rpath=$(patchelf --print-rpath $out/lib/llvmjit.so)
> -          nuke-refs -e $out $out/lib/llvmjit.so
> -          # Restore the correct rpath
> -          patchelf $out/lib/llvmjit.so --set-rpath "$rpath"
> -        ''}
> +        remove-references-to -t "${stdenv'.cc}" $out/lib/llvmjit_types.bc $(find $out/lib/bitcode -type f)
> +        # Stop lib depending on the -dev output of llvm
> +        remove-references-to -t "${llvmPackages.llvm.dev}" $out/lib/llvmjit.so

I didn't really think about the difference between quotes around a nix string interpolation and a bash variable - but that makes sense. Removed the quotes around the `${llvmPackages.llvm.dev}` and added them around `$out/lib/llvmjit.so` instead.
