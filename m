From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeak: fix build with LLVM 16
Date: Sat, 18 Nov 2023 17:37:57 +0000
Message-ID: <268227.rc1398244178@nixpkgs.nixlore.dev>
In-Reply-To: <268227.rc1398128718@nixpkgs.nixlore.dev>
References: <268227@nixpkgs.nixlore.dev> <268227.rc1398128718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268227#discussion_r1398244178
X-GitHub-Login: philiptaron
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

`env.NIX_CFLAGS_COMPILE` is definitely the majority. I also prefer `NIX_CFLAGS_COMPILE`, and I'll change it to that form as it works just fine.

```
$ rg env.NIX_CFLAGS_COMPILE | wc -l
816

$ rg NIX_CFLAGS_COMPILE | rg -v env | wc -l
236
```
