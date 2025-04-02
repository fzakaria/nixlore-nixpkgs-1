From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] SDL2: point alias to sdl2-compat
Date: Wed, 02 Apr 2025 06:06:36 +0000
Message-ID: <393386.c2771425811@nixpkgs.nixlore.dev>
In-Reply-To: <393386@nixpkgs.nixlore.dev>
References: <393386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393386#issuecomment-2771425811
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is `love` build failure:
```
       > In file included from modules/window/sdl/Window.cpp:43:
       > /nix/store/nhq38i6s7zyhaa4l9csp5d1f1hyfzdqa-sdl2-compat-2.32.52-dev/include/SDL2/SDL_syswm.h:68:10: fatal error: X11/Xlib.h: No such file or directory
       >    68 | #include <X11/Xlib.h>
       >       |          ^~~~~~~~~~~~
```
How does `love` opt into it? I don't see anything `x11` specific there. Is `#include·<SDL_syswm.h>` enough?
