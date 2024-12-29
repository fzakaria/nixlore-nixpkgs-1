From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: frozen-bubble / perl540Packages.SDL
Date: Sun, 29 Dec 2024 22:28:47 +0000
Message-ID: <369250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369250
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. Install frozen-bubble via whichever mechanism.

## Build log
```
error: builder for '/nix/store/wmhl00a1blx1g1i1acg2ifq9nf0w0hj7-perl5.40.0-SDL-2.548.drv' failed with exit code 2;
       last 25 log lines:
       >       |                 ^~~~~~~~~~~
       > <command-line>: note: this is the location of the previous definition
       > ExtUtils::Mkbootstrap::Mkbootstrap('blib/arch/auto/SDLx/LayerManager/LayerManager.bs')
       > gcc -shared -O2 -L/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib -fstack-protector-strong -o blib/arch/auto/SDLx/LayerManager/LayerManager.so lib/SDLx/LayerManager.o src/support/win32.o -L/nix/store/bci4gcad3cjhg0qa96xbp3b69al3bl3r-SDL-1.2.15/lib -Wl,-rpath,/nix/store/bci4gcad3cjhg0qa96xbp3b69al3bl3r-SDL-1.2.15/lib -lSDL -lpthread -L/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/lib -L/nix/store/nvdprj08gv0a3g0cvhi229bmadk226fw-SDL_gfx-2.0.27/lib -L/nix/store/6sbqqv6k51s1krlm3dgxh52ancvcflsm-SDL_mixer-1.2.12-dev/lib -L/nix/store/i1vac3cygcbpwpklvjy39x7h89rj1pja-SDL_image-1.2.12-dev/lib -L/nix/store/3pj46an4bhlh43nsr3kf6xrmgf7cmi61-SDL_ttf-2.0.11/lib -L/nix/store/zrrr4jdqhamdn64k77nsrcr66s0si1hq-SDL_net-1.2.8/lib -L/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/lib -L/nix/store/nvdprj08gv0a3g0cvhi229bmadk226fw-SDL_gfx-2.0.27/lib -L/nix/store/6sbqqv6k51s1krlm3dgxh52ancvcflsm-SDL_mixer-1.2.12-dev/lib -L/nix/store/i1vac3cygcbpwpklvjy39x7h89rj1pja-SDL_image-1.2.12-dev/lib -L/nix/store/3pj46an4bhlh43nsr3kf6xrmgf7cmi61-SDL_ttf-2.0.11/lib -L/nix/store/zrrr4jdqhamdn64k77nsrcr66s0si1hq-SDL_net-1.2.8/lib -lSDL
       > gcc -Isrc -I/nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE '-DVERSION="2.548"' '-DXS_VERSION="2.548"' -fPIC -DNOSIGCATCH -g -rdynamic -I/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/include/SDL -I/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/include/SDL -I/nix/store/nvdprj08gv0a3g0cvhi229bmadk226fw-SDL_gfx-2.0.27/include/SDL -I/nix/store/6sbqqv6k51s1krlm3dgxh52ancvcflsm-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/i1vac3cygcbpwpklvjy39x7h89rj1pja-SDL_image-1.2.12-dev/include/SDL -I/nix/store/3pj46an4bhlh43nsr3kf6xrmgf7cmi61-SDL_ttf-2.0.11/include/SDL -I/nix/store/zrrr4jdqhamdn64k77nsrcr66s0si1hq-SDL_net-1.2.8/include/SDL -I/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/include/SDL -I/nix/store/nvdprj08gv0a3g0cvhi229bmadk226fw-SDL_gfx-2.0.27/include/SDL -I/nix/store/6sbqqv6k51s1krlm3dgxh52ancvcflsm-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/i1vac3cygcbpwpklvjy39x7h89rj1pja-SDL_image-1.2.12-dev/include/SDL -I/nix/store/3pj46an4bhlh43nsr3kf6xrmgf7cmi61-SDL_ttf-2.0.11/include/SDL -I/nix/store/zrrr4jdqhamdn64k77nsrcr66s0si1hq-SDL_net-1.2.8/include/SDL '-D_GNU_SOURCE=1' -D_REENTRANT -I/nix/store/bci4gcad3cjhg0qa96xbp3b69al3bl3r-SDL-1.2.15/include/smpeg -I/nix/store/bci4gcad3cjhg0qa96xbp3b69al3bl3r-SDL-1.2.15/include -DHAVE_SDL -DHAVE_SDL_IMAGE -DUSE_THREADS -fPIC -c -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE '-D_FILE_OFFSET_BITS=64' -O2 -o lib/SDLx/SFont.o lib/SDLx/SFont.c
       > In file included from /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE/perl.h:46,
       >                  from lib/SDLx/SFont.xs:32:
       > /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE/config.h:5282:17: warning: "USE_THREADS" redefined
       >  5282 | #define         USE_THREADS             /**/
       >       |                 ^~~~~~~~~~~
       > <command-line>: note: this is the location of the previous definition
       > ExtUtils::Mkbootstrap::Mkbootstrap('blib/arch/auto/SDLx/SFont/SFont.bs')
       > gcc -shared -O2 -L/nix/store/65h17wjrrlsj2rj540igylrx7fqcd6vq-glibc-2.40-36/lib -fstack-protector-strong -o blib/arch/auto/SDLx/SFont/SFont.so lib/SDLx/SFont.o src/support/win32.o -L/nix/store/bci4gcad3cjhg0qa96xbp3b69al3bl3r-SDL-1.2.15/lib -Wl,-rpath,/nix/store/bci4gcad3cjhg0qa96xbp3b69al3bl3r-SDL-1.2.15/lib -lSDL -lpthread -L/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/lib -L/nix/store/nvdprj08gv0a3g0cvhi229bmadk226fw-SDL_gfx-2.0.27/lib -L/nix/store/6sbqqv6k51s1krlm3dgxh52ancvcflsm-SDL_mixer-1.2.12-dev/lib -L/nix/store/i1vac3cygcbpwpklvjy39x7h89rj1pja-SDL_image-1.2.12-dev/lib -L/nix/store/3pj46an4bhlh43nsr3kf6xrmgf7cmi61-SDL_ttf-2.0.11/lib -L/nix/store/zrrr4jdqhamdn64k77nsrcr66s0si1hq-SDL_net-1.2.8/lib -L/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/lib -L/nix/store/nvdprj08gv0a3g0cvhi229bmadk226fw-SDL_gfx-2.0.27/lib -L/nix/store/6sbqqv6k51s1krlm3dgxh52ancvcflsm-SDL_mixer-1.2.12-dev/lib -L/nix/store/i1vac3cygcbpwpklvjy39x7h89rj1pja-SDL_image-1.2.12-dev/lib -L/nix/store/3pj46an4bhlh43nsr3kf6xrmgf7cmi61-SDL_ttf-2.0.11/lib -L/nix/store/zrrr4jdqhamdn64k77nsrcr66s0si1hq-SDL_net-1.2.8/lib -lSDL -lSDL_image
       > gcc -Isrc -I/nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE '-DVERSION="2.548"' '-DXS_VERSION="2.548"' -fPIC -DNOSIGCATCH -g -rdynamic -I/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/include/SDL -I/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/include/SDL -I/nix/store/nvdprj08gv0a3g0cvhi229bmadk226fw-SDL_gfx-2.0.27/include/SDL -I/nix/store/6sbqqv6k51s1krlm3dgxh52ancvcflsm-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/i1vac3cygcbpwpklvjy39x7h89rj1pja-SDL_image-1.2.12-dev/include/SDL -I/nix/store/3pj46an4bhlh43nsr3kf6xrmgf7cmi61-SDL_ttf-2.0.11/include/SDL -I/nix/store/zrrr4jdqhamdn64k77nsrcr66s0si1hq-SDL_net-1.2.8/include/SDL -I/nix/store/rlkmvg3nljvwrspb62w7f45630yypdq4-SDL-1.2.15-dev/include/SDL -I/nix/store/nvdprj08gv0a3g0cvhi229bmadk226fw-SDL_gfx-2.0.27/include/SDL -I/nix/store/6sbqqv6k51s1krlm3dgxh52ancvcflsm-SDL_mixer-1.2.12-dev/include/SDL -I/nix/store/i1vac3cygcbpwpklvjy39x7h89rj1pja-SDL_image-1.2.12-dev/include/SDL -I/nix/store/3pj46an4bhlh43nsr3kf6xrmgf7cmi61-SDL_ttf-2.0.11/include/SDL -I/nix/store/zrrr4jdqhamdn64k77nsrcr66s0si1hq-SDL_net-1.2.8/include/SDL '-D_GNU_SOURCE=1' -D_REENTRANT -I/nix/store/bci4gcad3cjhg0qa96xbp3b69al3bl3r-SDL-1.2.15/include/smpeg -I/nix/store/bci4gcad3cjhg0qa96xbp3b69al3bl3r-SDL-1.2.15/include -DHAVE_SDL -DHAVE_SDL_GFX_PRIMITIVES -DUSE_THREADS -fPIC -c -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE '-D_FILE_OFFSET_BITS=64' -O2 -o lib/SDLx/Surface.o lib/SDLx/Surface.c
       > In file included from /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE/perl.h:46,
       >                  from lib/SDLx/Surface.xs:2:
       > /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/CORE/config.h:5282:17: warning: "USE_THREADS" redefined
       >  5282 | #define         USE_THREADS             /**/
       >       |                 ^~~~~~~~~~~
       > <command-line>: note: this is the location of the previous definition
       > lib/SDLx/Surface.xs: In function 'get_pixel32':
       > lib/SDLx/Surface.xs:25:25: error: implicit declaration of function '_calc_offset' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
       >    25 |     void* s =  pixels + _calc_offset(surface, x, y);
       >       |                         ^~~~~~~~~~~~
       > error building lib/SDLx/Surface.o from 'lib/SDLx/Surface.c' at /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/ExtUtils/CBuilder/Base.pm line 185.
       For full logs, run 'nix log /nix/store/wmhl00a1blx1g1i1acg2ifq9nf0w0hj7-perl5.40.0-SDL-2.548.drv'.
error: 1 dependencies of derivation '/nix/store/15a0br8l0aa6vy5d363z63gxqf82r40q-perl5.40.0-frozen-bubble-2.212.drv' failed to build
```
Full build failure log at https://gist.github.com/nipsy/f557bfa26f9d66a6ac0eb8394935f3f7.

## Metadata
```
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.6, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```
## Notify maintainers

@puckipedia

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369250
