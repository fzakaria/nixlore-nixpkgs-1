From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Fri, 03 Nov 2023 04:05:42 +0000
Message-ID: <264965.rc1381141427@nixpkgs.nixlore.dev>
In-Reply-To: <264965.rc1381139112@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev> <264965.rc1381139112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#discussion_r1381141427
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -381,4 +410,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +.overrideAttrs(previousAttrs: lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
> +  configurePlatforms = [ ];
> +
> +  # `qtbase` expects to find `cc` (with no prefix) in the
> +  # `$PATH`, so the following is needed even if
> +  # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
> +  depsBuildBuild = (previousAttrs.depsBuildBuild or []) ++ [ buildPackages.stdenv.cc ];
>  })

There is no `depsBuildBuild` in the original expression, so adding `depsBuildBuild=[]` to the native side will trigger rebuilds.

I expect that `staging` will merge to `master` before this PR is merged.  If that happens and I can avoid rebuilds, I will change the branch of this PR from `staging` to `master`.
