From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not allow version skew when cross-building gcc
Date: Wed, 20 Nov 2024 22:31:59 +0000
Message-ID: <352821.rc1851065678@nixpkgs.nixlore.dev>
In-Reply-To: <352821.rc1850454887@nixpkgs.nixlore.dev>
References: <352821@nixpkgs.nixlore.dev> <352821.rc1850454887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352821#discussion_r1851065678
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/all.nix b/pkgs/development/compilers/gcc/all.nix
> @@ -27,9 +27,25 @@ let
> [...]
> +        # Similar problems (but on a smaller scale) happen when a `gcc`
> +        # cross-compiler is built (`build` == `host` && `host` != `target`) built
> +        # by a mismatching version of a native compiler (`build` == `host` &&
> +        # `host` == `target`).
> +        #
> +        # Let's fix both problems by requiring the same compiler version for
> +        # cross-case.
> +        stdenv = if (stdenv.targetPlatform != stdenv.buildPlatform) && stdenv.cc.isGNU then pkgs."gcc${majorVersion}Stdenv" else stdenv;

Alright, makes sense to me. Wouldn’t the `stdenv.cc.isGNU` case here break compiling GCC in a Clang‐based cross setting though? I’m probably just mixing up my offsets…

(BTW, I think `callPackages` would be correct for this, and would allow overrides.)
