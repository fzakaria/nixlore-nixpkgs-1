From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeak: fix build with LLVM 16
Date: Sat, 18 Nov 2023 17:45:11 +0000
Message-ID: <268227.rc1398245187@nixpkgs.nixlore.dev>
In-Reply-To: <268227.rc1398128718@nixpkgs.nixlore.dev>
References: <268227@nixpkgs.nixlore.dev> <268227.rc1398128718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268227#discussion_r1398245187
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -140,7 +164,16 @@ in stdenv.mkDerivation {
> [...]
> +    ++ (lib.optionals stdenv.cc.isClang [
> +      # LLVM 16 turned these into errors (rightly, perhaps.)
> +      # Allow this package to continue to build despite this change.
> +      "-Wno-error=int-conversion"
> +      "-Wno-error=implicit-function-declaration"
> +      "-Wno-error=incompatible-function-pointer-types"
> +    ])
> +  );

```
> $ rg NIX_CFLAGS_COMPILE | rg -v env | wc -l
> 236
```

We've just done #217206 this year, it's unbelievable there are still that many instances of `NIX_CFLAGS_COMPILE`. Does the command count patterns like the following?

```
  env = {
    NIX_CFLAGS_COMPILE = "...";
  };
```
