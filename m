From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL_compat: use SDL3 through sdl2-compat
Date: Fri, 14 Mar 2025 16:27:17 +0000
Message-ID: <386495.c2725181263@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495#issuecomment-2725181263
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some experimenting and reading about dependency propagation my current
understanding is that the proper fix is to remove `propagatedBuildInputs` from
SDL{1,2,3} and SDL_compat.

My reasoning: Package B should add package A to `propagatedBuildInputs` if any
package C depending on package B also depends (directly) on package A, for
example, because compiling package C requires passing `-lB -lA` to the compiler.
This is not the case for any of the SDL libs; it is possible to compile a
package that only depends on the SDL itself (excluding standard dependencies
like libc). If you look at the outputs of `*-config` tools you can see that on
NixOS they only link to the SDL library.

`*-config` outputs
```sh
$ sdl-config --libs
-L/nix/store/ryxfmihhya90il7fij24g5l5l23vql9s-SDL-1.2.15/lib -Wl,-rpath,/nix/store/ryxfmihhya90il7fij24g5l5l23vql9s-SDL-1.2.15/lib -lSDL -lpthread -L/nix/store/nhrql1l31nyz7hg8n16mw3g4vza0r8zy-SDL-1.2.15-dev/lib -L/nix/store/nhrql1l31nyz7hg8n16mw3g4vza0r8zy-SDL-1.2.15-dev/lib -L/nix/store/nhrql1l31nyz7hg8n16mw3g4vza0r8zy-SDL-1.2.15-dev/lib

$ sdl2-config --libs
-L/nix/store/0k3g1sgznf7mpz1ycg0sdnlfb3r5405f-SDL2-2.32.0/lib -Wl,-rpath,/nix/store/0k3g1sgznf7mpz1ycg0sdnlfb3r5405f-SDL2-2.32.0/lib -Wl,--enable-new-dtags -lSDL2

$ pkg-config --libs sdl3
-L/nix/store/1lc2wbfgf3ll0qa5capjkp1b0dhi81m3-sdl3-3.2.6-lib/lib -Wl,-rpath,/nix/store/1lc2wbfgf3ll0qa5capjkp1b0dhi81m3-sdl3-3.2.6-lib/lib -Wl,--enable-new-dtags -lSDL3
```
It makes sense that this is the case: If an SDL app wants to create a window
then it calls `SDL_CreateWindow` which transfers the control to the shared
library `libSDL.so` which then either `dlopen`s or links directly to the
appropriate backend, like X11, and calls the appropriate functions there. Notice
that the app is oblivious to whether X11 is present in the system, it may as
well be talking to Wayland. The actual backend is a direct dependency of the
`libSDL.so` so it's present on the system due to being in `buildInputs` of SDL
package.

Of course, some packages may break the abstraction and choose to talk to
X11/Pipewire/Vulkan/whatever directly, bypassing the SDL, but then they should
declare it via their `buildInputs` and not rely on SDL to propagate it. This is
the case here, with SDL_compat depending on X11.

I have managed to build some simple applications after removing propagated build
inputs from the SDL packages and they are running fine so experimentally it
seems to be working too.

Is this correct or is there some other reason requiring the SDL packages to
propagate deps? @getchoo, perhaps you know since you've recently packaged SDL3.
