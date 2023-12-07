From: "seanybaggins" <seanybaggins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: Add mingw32 hostPlatform build support.
Date: Thu, 07 Dec 2023 16:23:23 +0000
Message-ID: <272117.rc1419234989@nixpkgs.nixlore.dev>
In-Reply-To: <272117.rc1418714292@nixpkgs.nixlore.dev>
References: <272117@nixpkgs.nixlore.dev> <272117.rc1418714292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272117#discussion_r1419234989
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freetype/default.nix b/pkgs/development/libraries/freetype/default.nix
> @@ -65,9 +75,10 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = glib.flattenInclude
>      # pkgsCross.mingwW64.pkg-config doesn't build
>      # makeWrapper doesn't cross-compile to windows #120726
> -    + lib.optionalString (!stdenv.hostPlatform.isMinGW) ''
> +    + ''
>      substituteInPlace $dev/bin/freetype-config \
>        --replace ${buildPackages.pkg-config} ${pkgsHostHost.pkg-config}
> +  '' + lib.optionalString (!stdenv.hostPlatform.isWindows) ''

That was a mistake. Only meant to do that for mingw. Force pushed to fix. Good catch!
