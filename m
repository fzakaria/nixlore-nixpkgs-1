From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gccNGPackages_15: init grust, dedupe flags, better pname in gcc
Date: Tue, 15 Jul 2025 14:40:34 +0000
Message-ID: <425294.rc2207707315@nixpkgs.nixlore.dev>
In-Reply-To: <425294.patch.18bb3a0a6e90@nixpkgs.nixlore.dev>
References: <425294@nixpkgs.nixlore.dev> <425294.patch.18bb3a0a6e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425294#discussion_r2207707315
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/common/libgrust/default.nix b/pkgs/development/compilers/gcc/ng/common/libgrust/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +      export LD_FOR_TARGET=${lib.getExe' stdenv.cc.bintools "$LD"}
> +
> +      export NIX_CFLAGS_COMPILE_FOR_BUILD+=' -DGENERATOR_FILE=1'
> +
> +      "$sourceRoot/../gcc/configure" $topLevelConfigureFlags
> +
> +      make \
> +        config.h

Is the outer configure just for `config.h`? I wonder if we can patch GCC so we don't need that any more.
