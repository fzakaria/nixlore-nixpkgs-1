From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surreal-engine: init at 2024-11-08
Date: Wed, 06 Nov 2024 11:02:14 +0000
Message-ID: <337069.c2459446162@nixpkgs.nixlore.dev>
In-Reply-To: <337069@nixpkgs.nixlore.dev>
References: <337069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337069#issuecomment-2459446162
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If windowing system selection is done at compile-time and this is expected for now(?), then we should control Wayland support via a switch in the derivation.
>
> Windowing system selection is controllable with the `ZWIDGET_DISPLAY_BACKEND` environment variable. ZWidget here being the in-house GUI toolkit Surreal Engine uses.
>
> `ZWIDGET_DISPLAY_BACKEND=[Wayland/X11/SDL2]`
```
↪ env ZWIDGET_DISPLAY_BACKEND=SDL2 SurrealEngine ~/Games/UnrealTournament
terminate called after throwing an instance of 'std::runtime_error'
  what():  Could not connect to Wayland display server via name
fish: Job 1, 'env ZWIDGET_DISPLAY_BACKEND=SDL…' terminated by signal SIGABRT (Abbruch)
```
Based on the stack trace from earlier
```
[...]
#6  0x00007ffff74bc4c7 in __cxa_throw () from /nix/store/s94fwp43xhzkvw8l8nqslskib99yifzi-gcc-13.3.0-lib/lib/libstdc++.so.6
#7  0x00007ffff77784f0 in wayland::display_t::display_t(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) [clone .cold] () from /nix/store/rdyy1sphkn7mavllg0bswm8w1c03fpz2-waylandpp-1.0.0-lib/lib/libwayland-client++.so.1
#8  0x000000000044167e in __static_initialization_and_destruction_0 () at /nix/store/v7dbfh5n7az2lcap0z1cv4jq0bikya8p-gcc-13.3.0/include/c++/13.3.0/bits/char_traits.h:358
#9  _GLOBAL__sub_I_wayland_display_window.cpp(void) () at /build/source/Thirdparty/ZWidget/src/window/wayland/wayland_display_window.cpp:1271
#10 0x00007ffff714a3ae in __libc_start_main_impl () from /nix/store/3bvxjkkmwlymr0fssczhgi39c3aj1l7i-glibc-2.40-36/lib/libc.so.6
#11 0x00000000004417d5 in _start ()
```
…I think the issue is [the global `WaylandDisplayWindow::s_waylandDisplay` variable at the start of `/Thirdparty/ZWidget/src/window/wayland/wayland_display_window.cpp`](https://github.com/dpjudas/SurrealEngine/blob/7c16d0973307f501fe6765300bfff354d881a7b7/Thirdparty/ZWidget/src/window/wayland/wayland_display_window.cpp#L7), since that always requires running `wayland::display_t()` on startup no matter what backend gets selected later.
