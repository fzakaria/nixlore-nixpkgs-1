From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bluefish: 2.2.16 -> 2.2.17, moderinize, move to by-name
Date: Sat, 26 Apr 2025 18:00:38 +0000
Message-ID: <400238.c2832488157@nixpkgs.nixlore.dev>
In-Reply-To: <400238@nixpkgs.nixlore.dev>
References: <400238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400238#issuecomment-2832488157
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got a compile error while building `libtool`

pretty sure that's unrelated to this pr, but I can try to fix it (should be trivial)

> Got a compile error while building `libtool`
> 
> ```
>        > libtool: compile:  gcc -DHAVE_CONFIG_H -DLOCALEDIR=\"/nix/store/7x7vyzqrcpxbgzbhvyjqca6n1sxv4q21-bluefish-2.2.17/share/locale\" -DPKGDATADIR=\"/nix/store/7x7vyzqrcpxbgzbhvyjqca6n1sxv4q21-bluefish-2.2.17/share/bluefish\" -I. -I../../src -g -O2 -Wall -pipe -Wno-deprecated-declarations -pthread -I/nix/store/vv4ayw153qjqygdhq9750vds1ds52q9x-gtk+3-3.24.49-dev/include/gtk-3.0 -I/nix/store/pcbm8kysbng9nvfmy67nwgqbj6a9j3ik-at-spi2-core-2.54.1-dev/include/atk-1.0 -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/gio-unix-2.0 -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include -I/nix/store/gdq1i8iwvxjznbfnmg83lg5sgy35qp8i-glib-2.82.5-dev/include/glib-2.0 -I/nix/store/yxyncg0y2b39kjgi4c52w74c4w1za7pg-glib-2.82.5/lib/glib-2.0/include -I/nix/store/8r8dhwxhpz5g7y7hc62ha7v3wgxmgjnf-cairo-1.18.2-dev/include/cairo -I/nix/store/71wylr6y7386imqjch2pr1p8d5ipr0hf-freetype-2.13.3-dev/include/freetype2 -I/nix/store/71wylr6y7386imqjch2pr1p8d5ipr0hf-freetype-2.13.3-dev/include -I/nix/store/gfvqh269a8q7axs7qv4z5ir46x7rwifk-gdk-pixbuf-2.42.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/8s41s33dgy5iy4a6ylfv600id9ff2ay9-pango-1.56.2-dev/include/pango-1.0 -I/nix/store/xf741shka5arzz4827rxzxwkqshllc6v-harfbuzz-10.2.0-dev/include/harfbuzz -I/nix/store/s4729mcil5rymvbrgfyv5y3ywmyxb7hx-libxml2-2.13.6-dev/include/libxml2 -I/nix/store/qs2j8khfpw7hs0zfijdhbv14lksxh8yw-enchant-2.6.9-dev/include/enchant-2 -c infb_gui.c  -fPIC -DPIC -o .libs/infb_gui.o
>        > infb_gui.c: In function 'infb_button_release_event':
>        > infb_gui.c:143:61: error: implicit declaration of function 'xmlNanoHTTPFetch' []
>        >   143 |                                                         if (xmlNanoHTTPFetch((const char *)aux,pstr,&info)==-1) {
>        >       |                                                             ^~~~~~~~~~~~~~~~
>        > infb_gui.c:223:67: warning: initialization discards 'const' qualifier from pointer target type []
>        >   223 |                                                 xmlErrorPtr err = xmlGetLastError();
>        >       |                                                                   ^~~~~~~~~~~~~~~
>        > make[4]: *** [Makefile:574: infb_gui.lo] Error 1
> ```

seems like a similar issue was also reported upstream (for an older release) https://sourceforge.net/p/bluefish/tickets/86/
