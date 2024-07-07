From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sun, 07 Jul 2024 09:43:18 +0000
Message-ID: <294504.rc1667655676@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1650543884@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1650543884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1667655676
X-GitHub-Login: wolfgangwalther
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

> Is this intentionally ignoring an error from find?

Not that I am aware of, this style was just copied from a few lines above, where it was previously used with nuke-refs. Changed to your suggestion!
