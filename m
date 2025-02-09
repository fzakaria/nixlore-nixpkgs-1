From: "Jak2k" <Jak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: text-engine
Date: Sun, 09 Feb 2025 13:14:47 +0000
Message-ID: <368664.c2646298557@nixpkgs.nixlore.dev>
In-Reply-To: <368664@nixpkgs.nixlore.dev>
References: <368664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368664#issuecomment-2646298557
X-GitHub-Login: Jak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build also fails for me:

```
error: builder for '/nix/store/m37abdhvgg27qd70nifhxlp5mw3jrizg-text-engine-0.1.1.drv' failed with exit code 1;
       last 25 log lines:
       > ../demo/demo.c:77:17: warning: unused variable 'self' [-Wunused-variable]
       >    77 |     DemoWindow *self = DEMO_WINDOW (object);
       >       |                 ^~~~
       > ../demo/demo.c:74:41: warning: unused parameter 'value' [-Wunused-parameter]
       >    74 |                           const GValue *value,
       >       |                           ~~~~~~~~~~~~~~^~~~~
       > ../demo/demo.c: In function 'main':
       > ../demo/demo.c:155:5: warning: 'G_APPLICATION_FLAGS_NONE' is deprecated: Use 'G_APPLICATION_DEFAULT_FLAGS' instead [-Wdeprecated-declarations]
       >   155 |     app = adw_application_new ("com.mattjakeman.TextEngine.Demo", G_APPLICATION_FLAGS_NONE);
       >       |     ^~~
       > In file included from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gio/giotypes.h:30,
       >                  from /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gio/gio.h:28,
       >                  from /nix/store/j073nmj1bbfpk50vh0sk256za3iqpxrz-gtk4-4.16.12-dev/include/gtk-4.0/gtk/css/gtkcsssection.h:24,
       >                  from /nix/store/j073nmj1bbfpk50vh0sk256za3iqpxrz-gtk4-4.16.12-dev/include/gtk-4.0/gtk/css/gtkcss.h:36,
       >                  from /nix/store/j073nmj1bbfpk50vh0sk256za3iqpxrz-gtk4-4.16.12-dev/include/gtk-4.0/gtk/gtk.h:29,
       >                  from /nix/store/1b81027id6mi675vpkdidk4066j0z1bb-libadwaita-1.6.3-dev/include/libadwaita-1/adwaita.h:9,
       >                  from ../demo/demo.c:26:
       > /nix/store/ck6zfmyhb81wjq86zy6jxdisf3i89a5x-glib-2.82.4-dev/include/glib-2.0/gio/gioenums.h:1545:3: note: declared here
       >  1545 |   G_APPLICATION_FLAGS_NONE GIO_DEPRECATED_ENUMERATOR_IN_2_74_FOR(G_APPLICATION_DEFAULT_FLAGS),
       >       |   ^~~~~~~~~~~~~~~~~~~~~~~~
       > ../demo/demo.c: At top level:
       > ../demo/demo.c:46:20: warning: 'properties' defined but not used [-Wunused-variable]
       >    46 | static GParamSpec *properties [N_PROPS];
       >       |                    ^~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/m37abdhvgg27qd70nifhxlp5mw3jrizg-text-engine-0.1.1.drv'.
```

The full logs: [log.txt](https://github.com/user-attachments/files/18724489/log.txt)
