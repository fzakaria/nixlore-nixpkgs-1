From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 24 Jun 2024 08:11:28 +0000
Message-ID: <294504.rc1650543884@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1650543884
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -125,70 +165,57 @@ let
> [...]
> -        ${lib.optionalString (!stdenv'.isDarwin) ''
> -          # Stop lib depending on the -dev output of llvm
> -          rpath=$(patchelf --print-rpath $out/lib/llvmjit.so)
> -          nuke-refs -e $out $out/lib/llvmjit.so
> -          # Restore the correct rpath
> -          patchelf $out/lib/llvmjit.so --set-rpath "$rpath"
> -        ''}
> +        remove-references-to -t "${stdenv'.cc}" $out/lib/llvmjit_types.bc $(find $out/lib/bitcode -type f)

Is this intentionally ignoring an error from `find`? If not, I think this can be rewritten as two separate commands (assuming the `$out` is an absolute path).
```suggestion
        remove-references-to -t "$NIX_CC" "$out/lib/llvmjit_types.bc"
        find "$out/lib/bitcode" -type f -exec remove-references-to -t "$NIX_CC" '{}' +
```
