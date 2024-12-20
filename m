From: "Mansindam" <Mansindam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDL2 ttf build environment
Date: Fri, 20 Dec 2024 20:29:29 +0000
Message-ID: <366927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366927
X-GitHub-Login: Mansindam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL2 sub libraries seem to all be broken

nix-shell -p SDL2 SDL2_ttf
```
#include <SDL2/SDL.h>
// Main sdl headers fine

#include <SDL2/SDL_ttf.h>
// ttf header broken
```
gcc test.c

Failure:
```
/nix/store/lvjkwpp7x536cd9y53syxbg0lvzanz99-SDL2_ttf-2.0.15/include/SDL2/SDL_ttf.h:34:10: fatal error: SDL.h: No such file or directory
   34 | #include "SDL.h"
```
In english: The ttf header can't find the main SDL headers from it's isolated location, same result with SDL_audio etc..

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366927
