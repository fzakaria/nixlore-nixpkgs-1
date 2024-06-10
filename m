From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Mon, 10 Jun 2024 19:14:39 +0000
Message-ID: <318047.rc1633719769@nixpkgs.nixlore.dev>
In-Reply-To: <318047.rc1633702971@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.rc1633702971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1633719769
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/julius/darwin-fixes.patch b/pkgs/games/julius/darwin-fixes.patch
> @@ -0,0 +1,55 @@
> [...]
> +     # setting variables that will populate Info.plist
> +     set(MACOSX_BUNDLE_GUI_IDENTIFIER "com.github.bvschaik.julius")
> +     set(MACOSX_BUNDLE_BUNDLE_NAME ${USER_FRIENDLY_NAME})
> +-    set(CMAKE_OSX_DEPLOYMENT_TARGET "10.10" CACHE STRING "Minimum OS X deployment version" FORCE)
> ++    set(CMAKE_OSX_DEPLOYMENT_TARGET "11.00" CACHE STRING "Minimum OS X deployment version" FORCE)
> +     set(MACOSX_BUNDLE_ICON_FILE "julius.icns")
> +     set(MACOSX_BUNDLE_BUNDLE_VERSION
> +         "${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}.${PROJECT_VERSION_PATCH}${VERSION_REVISION}")

i think nix uses `stdenv.hostPlatform.darwinMinVersion` which defaults to `10.12` for x64-darwin and '`11.0` for aarch64-darwin. so if removed i get this warning.
```
ld: warning: dylib (/nix/store/zrwsv2z59c7qh7d9vz1shsm94gqraf83-SDL2_mixer-2.8.0/lib/libSDL2_mixer.dylib) was built for newer macOS version (10.12) than being linked (10.10)ld: warning:
ld: warning: dylib (/nix/store/8ln1y8kjjnj2fmq7vgsd80n4zpvv83ri-libpng-apng-1.6.43/lib/libpng.dylib) was built for newer macOS version (10.12) than being linked (10.10)
ld: warning: dylib (/nix/store/rb5dqrswj7z4kssikk625260mbkfw9qk-zlib-1.3.1/lib/libz.dylib) was built for newer macOS version (10.12) than being linked (10.10)
dylib (/nix/store/bdzb4sp8nvbghpdr43ar5zy4gac69ww6-SDL2-2.30.2/lib/libSDL2.dylib) was built for newer macOS version (10.12) than being linked (10.10)
```
but if i comment it out in the diff builds and links fine with no warnings.
