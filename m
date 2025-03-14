From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pkgs/development/compilers/llvm/common/default.?= =?utf-8?q?nix:_move_patches_into=E2=80=A6?=
Date: Fri, 14 Mar 2025 19:30:53 +0000
Message-ID: <389658.rc1996162016@nixpkgs.nixlore.dev>
In-Reply-To: <389658.rc1996016295@nixpkgs.nixlore.dev>
References: <389658@nixpkgs.nixlore.dev> <389658.rc1996016295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389658#discussion_r1996162016
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -80,232 +81,7 @@ let
> [...]
> -              "libclc/use-default-paths.patch" = [
> -                {
> -                  after = "19";
> -                  path = ../19;
> -                }
> -              ];
> -            };
> +            patches = args.patches or import ./patches.nix;

Another quick fire message; mistakes likely.

I'm imagining `patchesFn => patches => patches`:

```nix
{ lib, patchesFn ? lib.id }: { patches = patchesFn (import ./patches); }
```

So that one could pass in as an example, to drop a patch from the package set:
```nix
llvmPackages.override {
  patchesFn = lib.flip builtins.removeAttrs ["clang/gnu-install-dirs.patch"];
}
```

If you wanted to supply an entirely new set of patches:

```nix
llvmPackages.override {
  patchesFn = _: {
    # ... new patches go here ...
  };
}
```
