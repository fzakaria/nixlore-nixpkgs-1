From: "N-R-K" <N-R-K@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Wed, 19 Mar 2025 22:58:52 +0000
Message-ID: <334195.c2738415008@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-2738415008
X-GitHub-Login: N-R-K
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkg-config` is patched to ignore `Requires.private` for `--cflags` without `--static`, whereas `libpkgconf` is not.

Okay so I've been looking into this a bit and here are my findings. First a real world example using `xft`:
```
[/tmp]~> cat test.c
#include <X11/Xft/Xft.h>
int main(void) { (void)&XftFontClose; return 0; }
[/tmp]~> grep 'Requires' /usr/lib64/pkgconfig/xft.pc
Requires: xproto
Requires.private: xrender, fontconfig, freetype2
[/tmp]~> pkg-config --cflags xft
-I/usr/include/freetype2 -I/usr/include/harfbuzz -I/usr/include/glib-2.0 -I/usr/lib64/glib-2.0/include
[/tmp]~> gcc -o /dev/null test.c $(pkg-config --cflags --libs xft)
```
Using the "standard" pkg-config behavior, it all goes well. Now if I use a patched version (https://github.com/skeeto/u-config/commit/62c88c0803f05ba33deb6151a20ca5d6b61598b6) that ignores `Requires.private` for non static invocation, I get an empty `--cflags` and the build fails:
```
[/tmp]~> ./pkg-config-ignore-private-cflags --cflags xft

[/tmp]~> gcc -o /dev/null test.c $(./pkg-config-ignore-private-cflags --cflags --libs xft)
In file included from test.c:1:
/usr/include/X11/Xft/Xft.h:40:10: fatal error: ft2build.h: No such file or directory
   40 | #include <ft2build.h>
      |          ^~~~~~~~~~~~
compilation terminated.
```
The is because xft includes freetype headers - which the compiler fails to find without freetype's `Cflags:`.

- - -

In short, there's 3 cases:

1) Required, always (`Requires:`).
2) Required, only when static.
3) Required when static, but headers (`Cflags:`) required always. (`Requires.private`).

nix seems to be assuming the 2nd kind for transitive dependencies (which IMO is reasonable), but `pkg-config` assumes the 3rd kind. Worse, pc files seems to have no way of differentiating between the 2nd and 3rd case. And so `pkg-config` treats everything as the 3rd case, even when it might've been the 2nd case to be "safe".

I don't know what should or could be done on nix's side, but my initial impression is that ideally pc files should allow some way (`Requires.really_private` or w/e) for packages to describe themselves as the 2nd kind rather than implicitly degrading to the 3rd.

(ping: @skeeto @marcin-serwin)
