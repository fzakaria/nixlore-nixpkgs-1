From: "lavenderdotpet" <lavenderdotpet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: unstable-2024-04-13 -> unstable-2025-06-25
Date: Tue, 28 Oct 2025 20:13:07 +0000
Message-ID: <423035.c3458291735@nixpkgs.nixlore.dev>
In-Reply-To: <423035@nixpkgs.nixlore.dev>
References: <423035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423035#issuecomment-3458291735
X-GitHub-Login: lavenderdotpet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa @necrophcodr
currently when building fteqw on ustable you get this error
```
error: Cannot build '/nix/store/k5blf9rjf4pfqgvmnxhbg592q5sgxxzq-fteqw-0-unstable-2025-06-25.drv'.
       > /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include/vulkan/vulkan.h:52:10: fatal error: xcb/xcb.h: No such file or directory
```
```
error: Cannot build '/nix/store/k5blf9rjf4pfqgvmnxhbg592q5sgxxzq-fteqw-0-unstable-2025-06-25.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/ckc44s26xk878rwc1ch2jr0rb5vbmp3r-fteqw-0-unstable-2025-06-25
       Last 25 log lines:
       > compilation terminated.
       > make[4]: *** [Makefile:1891: /build/source/engine/release/m_linux/gl_shadow.o] Error 1
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/gl_rsurf.d'.
       > In file included from /build/source/engine/gl/../vk/vkrenderer.h:31,
       >                  from /build/source/engine/gl/gl_shader.c:28:
       > /nix/store/icyb0ffm7i4sajzphnf818firkqlx71h-vulkan-headers-1.4.328.0/include/vulkan/vulkan.h:52:10: fatal error: xcb/xcb.h: No such file or directory
       >    52 | #include <xcb/xcb.h>
       >       |          ^~~~~~~~~~~
       > compilation terminated.
       > make[4]: *** [Makefile:1891: /build/source/engine/release/m_linux/gl_shader.o] Error 1
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/ltface.d'.
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/gl_warp.d'.
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/r_2d.d'.
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/gl_draw.d'.
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/gl_vidcommon.d'.
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/gl_rmain.d'.
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/gl_font.d'.
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/gl_rlight.d'.
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/r_surf.d'.
       > Makefile:1891: warning: pattern recipe did not update peer target '/build/source/engine/release/m_linux/gl_backend.d'.
       > make[3]: *** [Makefile:1964: _out-rel] Error 2
       > make[2]: *** [Makefile:1989: _clsv-rel] Error 2
       > make[1]: *** [Makefile:2077: m-tmp] Error 2
       > make: *** [Makefile:2086: m-rel] Error 2
       > make: Leaving directory '/build/source/engine'
       For full logs, run:
         nix log /nix/store/k5blf9rjf4pfqgvmnxhbg592q5sgxxzq-fteqw-0-unstable-2025-06-25.drv
```
