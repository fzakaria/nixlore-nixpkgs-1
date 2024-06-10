From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: darwin build, add maintainer
Date: Mon, 10 Jun 2024 17:36:24 +0000
Message-ID: <318047.rc1633614887@nixpkgs.nixlore.dev>
In-Reply-To: <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
References: <318047@nixpkgs.nixlore.dev> <318047.patch.fc7e5a2b819f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318047#discussion_r1633614887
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

this seems like something is off in cmake/FindSDL2mixer.cmake tho this seems to work too
