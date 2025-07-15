From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gccNGPackages_15: init grust, dedupe flags, better pname in gcc
Date: Tue, 15 Jul 2025 14:46:58 +0000
Message-ID: <425294.rc2207723237@nixpkgs.nixlore.dev>
In-Reply-To: <425294.rc2207707315@nixpkgs.nixlore.dev>
References: <425294@nixpkgs.nixlore.dev> <425294.rc2207707315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425294#discussion_r2207723237
X-GitHub-Login: RossComputerGuy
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

I'm not sure, still figuring things out. I've ran into a configure error about the C++ dependency style not being right.
