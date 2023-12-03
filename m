From: "eryngion" <eryngion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] qt5: cross compile with a clean separation of build and host binaries
Date: Sun, 03 Dec 2023 13:12:05 +0000
Message-ID: <267311.rc1413077064@nixpkgs.nixlore.dev>
In-Reply-To: <267311.patch.9b5279db6b7f@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev> <267311.patch.9b5279db6b7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311#discussion_r1413077064
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -30,46 +29,41 @@
> [...]
> -    dontBuild = true;
> -    installPhase = ''
> -      mkdir -p $out/bin
> -      ln -s '${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config' $out/bin/pkg-config
> +  isCrossBuild = stdenv.buildPlatform != stdenv.hostPlatform;
> +
> +  # qtwebengine requires its own very particular specially patched for qt version of gn
> +  gnQtWebengine = with srcs.qtwebengine; buildPackages.gn.overrideAttrs {

If this thing is too scary I can just remove it, but there will be one less binary shared between native and cross builds.
