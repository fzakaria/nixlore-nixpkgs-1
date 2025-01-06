From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ihaskell: Fix package dataset path
Date: Mon, 06 Jan 2025 00:21:44 +0000
Message-ID: <371302.rc1903380471@nixpkgs.nixlore.dev>
In-Reply-To: <371302.patch.5e29f083f80f@nixpkgs.nixlore.dev>
References: <371302@nixpkgs.nixlore.dev> <371302.patch.5e29f083f80f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371302#discussion_r1903380471
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/ihaskell/wrapper.nix b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
> @@ -22,7 +22,7 @@ let
>    );
>    ihaskellSh = writeScriptBin "ihaskell-notebook" ''
>      #! ${stdenv.shell}
> -    export GHC_PACKAGE_PATH="$(echo ${ihaskellEnv}/lib/*/package.conf.d| tr ' ' ':'):$GHC_PACKAGE_PATH"
> +    export GHC_PACKAGE_PATH="$(${ihaskellEnv}/bin/ghc --print-global-package-db):$GHC_PACKAGE_PATH"

See https://ghc.gitlab.haskell.org/ghc/doc/users_guide/using.html#ghc-flag-print-global-package-db .
