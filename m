From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 24 Jun 2024 08:48:42 +0000
Message-ID: <294504.rc1650607896@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.73cb40366df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1650607896
X-GitHub-Login: tie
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

FWIW quotes are a bit redundant here since they don’t actually escape an arbitrary string with context (and neither does escapeShellArg). For example, I can’t recall any limitations on the configured Nix store path or `--redirect` flag, so technically it can contain quotes. Instead, it’s possible to pass this as a derivation argument and then use a shell variable.

In practice, however, I’m pretty sure that *a lot* of other things will break before the build even reaches this derivation should some paths contain whitespace or quotes.
