From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teams.sdl needs maintainers
Date: Wed, 14 May 2025 13:55:54 +0000
Message-ID: <405245.c2880350217@nixpkgs.nixlore.dev>
In-Reply-To: <405245@nixpkgs.nixlore.dev>
References: <405245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405245#issuecomment-2880350217
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We certainly should adopt `sdl3-*` and both of the `sdl2-compat`/`SDL_compat` (i think the SDL_compat already happened). I agree completely here!

We should aim to drop the packages `SDL2_mixer_2_0`/`SDL2_classic_mixer_2_0`, those two are basically unused and rely on outdated versions. The sdl team is listed as maintainers, sure - but the packages need to go, see https://github.com/NixOS/nixpkgs/pull/402279.

We should also get https://github.com/NixOS/nixpkgs/pull/404501 merged.

As to `SDL2_sound`: `narsil` is the only consumer of that. However: We are not passing the `-DSUPPORT_SDL2_SOUND=ON` cmake flag to it. In fact, we are not even building it with cmake! Thus, `SDL2_sound` might not even be required anymore at all. I am open to what we do with it, but we might not want to maintain unused libraries and instead rather drop them.

Further, a significant number of `SDL2` dependents are hidden in the [AppImage FHS environment](). I already dropped `SDL` (1.x) from AppImage in https://github.com/NixOS/nixpkgs/pull/376376. However, SDL2 is [still on that list](https://github.com/LordGrimmauld/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L177) despite not being listed in the [upstream exclude list](https://github.com/AppImageCommunity/pkg2appimage/blob/master/excludelist). It might be possible to drop SDL2 from there, cutting dependents significantly.

I am happy to drop maintenance on any weird `SDL` 1.x library that isn't used in something important. `dosbox` still depends on `SDL` 1.x, that is one of the very few i actually care about. We have many retro games using SDL, some of which introduced by dolstra himself. We might not want to maintain those for all eternity.

I will also note `slic3r`depends on the (currently broken because gcc 14) `perlPackages.SDL`. We have both prusa and orca slicers which are more modern forks. We should consider either fixing or dropping the perl SDL.

Thats about all i have on my immediate bucket list regarding SDL.

PS: We probably also should get that matrix channel started...
