From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Wed, 25 Oct 2023 05:23:34 +0000
Message-ID: <263082.rc1371168779@nixpkgs.nixlore.dev>
In-Reply-To: <263082.patch.ec58a9ef9e08@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev> <263082.patch.ec58a9ef9e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#discussion_r1371168779
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/dependencies.nix b/pkgs/development/compilers/gcc/common/dependencies.nix
> @@ -88,5 +85,8 @@ in
>    ;
>  
>    # threadsCross.package after gcc6 so i assume its okay for 4.8 and 4.9 too
> -  depsTargetTarget = optionals (!withoutTargetLibc && threadsCross != { } && threadsCross.package != null) [ threadsCross.package ];
> +  depsTargetTarget = optionals (!withoutTargetLibc && threadsCross != { } && threadsCross.package != null) [ threadsCross.package ]
> +  ++ [
> +    stdenv.cc.bintools # For linking code at run-time

```
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.stdenv.cc.bintools ? __spliced
false
```

stdenv itself is spliced though but its not useful here unless you do `stdenv.__spliced.targetTarget.cc.bintools`
