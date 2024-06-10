From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Mon, 10 Jun 2024 20:17:41 +0000
Message-ID: <318047.rc1633779671@nixpkgs.nixlore.dev>
In-Reply-To: <318047.rc1633702971@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.rc1633702971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1633779671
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

so i think you can use the newer SDK and still have a lower deployment target. most of the reason i've seen overrideSDK used is when the build breaks due to using features from the newer sdk, like alligned_alloc. however, this package seems to build fine without the top-level override so it does seem unnecessary.

so i guess remove overrideSDK in top-level and then comment out or remove the line `set(CMAKE_OSX_DEPLOYMENT_TARGET "11.00" CACHE STRING "Minimum OS X deployment version" FORCE)` in the cmake file and then should be all done.
