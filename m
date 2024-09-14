From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gcc6,gcc6Stdenv,gfortran6,gcj}: drop
Date: Sat, 14 Sep 2024 02:51:55 +0000
Message-ID: <341714.rc1759649528@nixpkgs.nixlore.dev>
In-Reply-To: <341714.patch.de4388c60989@nixpkgs.nixlore.dev>
References: <341714@nixpkgs.nixlore.dev> <341714.patch.de4388c60989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341714#discussion_r1759649528
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -266,35 +263,8 @@ in
> [...]
> -# defaults to the impure, system location and causes the build to fail.
> -++ optional (is6 && hostPlatform.isDarwin) ./6/libstdc++-disable-flat_namespace.patch
> -
> -## gcc 5.0 and older ##############################################################################
> -
> -++ optional (!atLeast6) ./parallel-bconfig.patch
> -
> +++ optional ((is7 || is8) && !atLeast9 && targetPlatform.libc == "musl") ./libgomp-dont-force-initial-exec.patch

Oh wait, the diff just moved it down here. Guess it's fine.
