From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Fri, 13 Sep 2024 19:44:47 +0000
Message-ID: <326699.rc1759407216@nixpkgs.nixlore.dev>
In-Reply-To: <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1759407216
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +      xorg.libX11
> +      xorg.libXcursor
> +      xorg.libXext
> +      xorg.libXfixes
> +      xorg.libXi
> +      xorg.libXrandr
> +    ]
> +    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Cocoa ]);

```
FAILED: CMakeFiles/SDL3-shared.dir/src/camera/coremedia/SDL_camera_coremedia.m.o
/nix/store/47q7yzcpvricxs04vj1skfazym9jcwx2-clang-wrapper-16.0.6/bin/clang -DDLL_EXPORT -DSDL_BUILD_MAJOR_VERSION=3 -DSDL_BUILD_MICRO_VERSION=2 -DSDL_BUILD_MINOR_VERSION=1 -DUSING_GENERATED_CONFIG_H -I/tmp/nix-build-sdl3-3.1.2-unstable-2024-08-01.drv-0/source/build/include-config-release -I/tmp/nix-build-sdl3-3.1.2-unstable-2024-08-01.drv-0/source/build/include -I/tmp/nix-build-sdl3-3.1.2-unstable-2024-08-01.drv-0/source/include -I/tmp/nix-build-sdl3-3.1.2-unstable-2024-08-01.drv-0/source/src -x objective-c -O3 -DNDEBUG -std=gnu17 -fPIC -fvisibility=hidden -Wall -Wundef -Wfloat-conversion -fno-strict-aliasing -Wdocumentation -Wdocumentation-unknown-command -fcomment-block-commands=threadsafety -Wshadow -Wno-unused-local-typedefs -Wimplicit-fallthrough -fcolor-diagnostics -idirafter/tmp/nix-build-sdl3-3.1.2-unstable-2024-08-01.drv-0/source/src/video/khronos -Wno-error=deprecated-declarations -D_REENTRANT -fobjc-arc  -x objective-c -MD -MT CMakeFiles/SDL3-shared.dir/src/camera/coremedia/SDL_camera_coremedia.m.o -MF CMakeFiles/SDL3-shared.dir/src/camera/coremedia/SDL_camera_coremedia.m.o.d -o CMakeFiles/SDL3-shared.dir/src/camera/coremedia/SDL_camera_coremedia.m.o -c /tmp/nix-build-sdl3-3.1.2-unstable-2024-08-01.drv-0/source/src/camera/coremedia/SDL_camera_coremedia.m
/tmp/nix-build-sdl3-3.1.2-unstable-2024-08-01.drv-0/source/src/camera/coremedia/SDL_camera_coremedia.m:29:9: fatal error: 'AVFoundation/AVFoundation.h' file not found
#import <AVFoundation/AVFoundation.h>
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
```
Let me try to get it building locally, and I'll add what's needed.
