From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Thu, 26 Oct 2023 08:28:06 +0000
Message-ID: <263082.rc1372784749@nixpkgs.nixlore.dev>
In-Reply-To: <263082.rc1371168779@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev> <263082.rc1371168779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#discussion_r1372784749
X-GitHub-Login: ghost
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

Latest push adds a `targetPackages_bintools` to the top level, which is basically just `targetPackages.stdenv.cc.bintools` except that it gets spliced.
