From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] mesa: fix building with llvm
Date: Fri, 26 Jul 2024 15:39:31 +0000
Message-ID: <330112.rc1693271606@nixpkgs.nixlore.dev>
In-Reply-To: <330112@nixpkgs.nixlore.dev>
References: <330112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330112#discussion_r1693271606
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -171,6 +171,8 @@ in stdenv.mkDerivation {
>    # Needed to discover llvm-config for cross
>    preConfigure = ''
>      PATH=${llvmPackages.libllvm.dev}/bin:$PATH
> +  '' + lib.optionalString (stdenv.targetPlatform.useLLVM or false) ''
> +    export PKG_CONFIG_PATH_FOR_BUILD="${glslang}/lib/pkgconfig:$PKG_CONFIG_PATH_FOR_BUILD"

```suggestion
    export PKG_CONFIG_PATH_FOR_BUILD="${buildPackages.glslang}/lib/pkgconfig:$PKG_CONFIG_PATH_FOR_BUILD"
```

Otherwise it'll be wrong for cross



Why is this necessary when `depsBuildBuild` has `pkg-config` and `nativeBuildInputs` has `glslang` already. Needs a comment so it wont be removed.
