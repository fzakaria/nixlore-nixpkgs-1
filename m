From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Mon, 10 Jun 2024 18:54:21 +0000
Message-ID: <318047.rc1633699161@nixpkgs.nixlore.dev>
In-Reply-To: <318047.rc1633614887@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.rc1633614887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1633699161
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/julius/darwin-fixes.patch b/pkgs/games/julius/darwin-fixes.patch
> @@ -0,0 +1,65 @@
> [...]
> ++++ b/src/platform/sound_device.c
> +@@ -6,7 +6,12 @@
> + #include "platform/vita/vita.h"
> + 
> + #include "SDL.h"
> ++
> ++#ifdef __APPLE__
> ++#include "SDL2/SDL_mixer.h"

for some reason it is adding `Headers` to the path it located, which seems incorrect. this patch fixes that.
```diff
diff --git a/cmake/FindSDL2_mixer.cmake b/cmake/FindSDL2_mixer.cmake
index 29cc683..1fa28a1 100644
--- a/cmake/FindSDL2_mixer.cmake
+++ b/cmake/FindSDL2_mixer.cmake
@@ -93,7 +93,6 @@ ELSE()
         PATH_SUFFIXES include include/SDL2
         PATHS ${SDL2_SEARCH_PATHS}
       )
-      set(SDL2_MIXER_INCLUDE_DIR "${SDL2_MIXER_INCLUDE_DIR}/Headers")
     endif()
 
     if(NOT APPLE OR NOT EXISTS "${SDL2_MIXER_INCLUDE_DIR}/SDL_mixer.h")
```
