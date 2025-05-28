From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-wrapper: add special case for FreeBSD headers
Date: Wed, 28 May 2025 22:50:08 +0000
Message-ID: <384615.rc2112888937@nixpkgs.nixlore.dev>
In-Reply-To: <384615.patch.0ab9f97fcc01@nixpkgs.nixlore.dev>
References: <384615@nixpkgs.nixlore.dev> <384615.patch.0ab9f97fcc01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384615#discussion_r2112888937
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -336,12 +336,25 @@ let
> [...]
> +            ''
> +              echo "-idirafter ${lib.getLib cc}/lib/clang/${clangVersion}/include" >> $out/nix-support/cc-cflags
> +            ''
> +          else
> +            ''
> +              ln -s "${lib.getLib cc}/lib/clang/${clangVersion}/include" "$rsrc"
> +            ''
> +        );

to avoid mass rebuild
```suggestion
        ''
        # clang standard c headers are incompatible with FreeBSD so we have to put them in -idirafter instead of -resource-dir
        # see https://github.com/freebsd/freebsd-src/commit/f382bac49b1378da3c2dd66bf721beaa16b5d471
        + (
          if stdenv.targetPlatform.isFreeBSD then
            ''
              echo "-idirafter ${lib.getLib cc}/lib/clang/${clangVersion}/include" >> $out/nix-support/cc-cflags
            ''
          else
            ''
              ln -s "${lib.getLib cc}/lib/clang/${clangVersion}/include" "$rsrc"
            ''
        ) + ''
          echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
        '';
```
