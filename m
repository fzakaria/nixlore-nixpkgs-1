From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Wed, 02 Apr 2025 07:34:29 +0000
Message-ID: <393386.c2771592822@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2771592822
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I can do whatever workarounds are acceptable.

Just just to be perfectly clear let me ask it another way around: does `love` use knowledge `libX11` in any way? Or does it use `<SDL_syswm.h>` with whatever backend it provides? I see the code for android and macos windowing systems in `src/modules/window/sdl/Window.cpp`.

In an ideal world of `nixpkgs` supporting all of those targets what would `love` need to write as a build input? A big bunch of `if`s that selects a correct backend based on target? `if linux then xorg.libX11 elif macos whatever-macos-uses elif andriod whatever-android-uses`? Wout it not be easier of `SDL2` provided it as an output? at least via `passthru` (if you want to make it explicit) that users could use instead of guessing a backend SDL2 happens to implement?
