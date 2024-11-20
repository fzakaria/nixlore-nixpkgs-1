From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: do not allow version skew when cross-building gcc
Date: Wed, 20 Nov 2024 14:49:38 +0000
Message-ID: <352821.rc1850454887@nixpkgs.nixlore.dev>
In-Reply-To: <352821.patch.90474914ee2c@nixpkgs.nixlore.dev>
References: <352821@nixpkgs.nixlore.dev> <352821.patch.90474914ee2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352821#discussion_r1850454887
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

Do you think there’s a way to make it viable to do this as an assertion on the version instead, and wire things up so that the correct `stdenv` is used by default in `all-packages.nix` or similar? It seems like this would silently eat overridden `stdenv`s for cross‐compilers, which seems a little sad.

(And: We seem to build cross GCCs with Clang without issue on Darwin, is that just us getting lucky?)
