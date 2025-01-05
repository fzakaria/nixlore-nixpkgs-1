From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gnome-extension-manager
Date: Sun, 05 Jan 2025 16:09:17 +0000
Message-ID: <371171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371171
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I want to install `gnome-extension-manager` on NixOS via:
```
environment.systemPackages = with pkgs; [
    gnome-extension-manager
];
```
This fails with:
```
error: builder for '/nix/store/f3vxqrxd1ajraywwzppjd2vvgsldf4b0-text-engine-0.1.1.drv' failed with exit code 1;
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
       > In file included from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/giotypes.h:30,
       >                  from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gio.h:28,
       >                  from /nix/store/nqw2587xv32fcdsl39c3a83a1mchkv1j-gtk4-4.16.3-dev/include/gtk-4.0/gtk/css/gtkcsssection.h:24,
       >                  from /nix/store/nqw2587xv32fcdsl39c3a83a1mchkv1j-gtk4-4.16.3-dev/include/gtk-4.0/gtk/css/gtkcss.h:36,
       >                  from /nix/store/nqw2587xv32fcdsl39c3a83a1mchkv1j-gtk4-4.16.3-dev/include/gtk-4.0/gtk/gtk.h:29,
       >                  from /nix/store/6zd4v1zw6nmnyarnr29ckzqzyrzg0jn7-libadwaita-1.6.2-dev/include/libadwaita-1/adwaita.h:9,
       >                  from ../demo/demo.c:26:
       > /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/gio/gioenums.h:1545:3: note: declared here
       >  1545 |   G_APPLICATION_FLAGS_NONE GIO_DEPRECATED_ENUMERATOR_IN_2_74_FOR(G_APPLICATION_DEFAULT_FLAGS),
       >       |   ^~~~~~~~~~~~~~~~~~~~~~~~
       > ../demo/demo.c: At top level:
       > ../demo/demo.c:46:20: warning: 'properties' defined but not used [-Wunused-variable]
       >    46 | static GParamSpec *properties [N_PROPS];
       >       |                    ^~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/f3vxqrxd1ajraywwzppjd2vvgsldf4b0-text-engine-0.1.1.drv'.
error: 1 dependencies of derivation '/nix/store/ndar9j03qn7mflyvp85pkv71rp3yi8k3-gnome-extension-manager-0.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1cm31jk3xp5ln6skwqx5yp5kap9522c1-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/51wwzv26gmjdc49p5zc7z9i7qgnnk5ym-nixos-system-barahir-25.05.20250102.6df2492.drv' failed to build
```
The full log acquired by running `nix log /nix/store/f3vxqrxd1ajraywwzppjd2vvgsldf4b0-text-engine-0.1.1.drv`: https://pastebin.com/Mum00M8D

## Steps To Reproduce

Steps to reproduce the behavior:

See above.

## Expected behavior

I can install and run `gnome-extension-manager`.

## Screenshots

None.

## Additional context

I'm using flakes. When I remove the package from my list, the system compiles normally.
My whole config is this: https://github.com/bellackn/nixos-config

## Metadata
```
- system: `"x86_64-linux"`
- host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.11`
- channels(root): `"nixos-24.05"`
- nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`
```
## Notify maintainers

@foo-dogsquared

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371171
