From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Tilix
Date: Wed, 01 Jan 2025 14:47:10 +0000
Message-ID: <369973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369973
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. add tilix to programs
2. build nixos

## Build log

Build Log
```
warning: download buffer is full; consider increasing the 'download-buffer-size' setting
error: builder for '/nix/store/srn63gzxdrrw52pxba2dgd22f1pl8iv1-libgda-5.2.10.drv' failed with exit code 2;
       last 25 log lines:
       >       |         ^~~~~~~~~~~~~
       > gda-data-model-import.c: In function 'gda_data_model_import_set_property':
       > gda-data-model-import.c:750:22: warning: unused variable 'string' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
       >   750 |         const gchar *string;
       >       |                      ^~~~~~
       > In file included from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/glist.h:34,
       >                  from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/ghash.h:36,
       >                  from /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib.h:52:
       > gda-data-model.c: In function 'gda_data_model_import_from_model':
       > /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gmem.h:270:19: warning: argument 1 range [18446744071562067968, 18446744073709551615] exceeds maximum object size 9223372036854775807 [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Walloc-size-larger-than_003d-Walloc-size-larger-than=8;;]
       >   270 |             __p = g_##func##_n (__n, __s);                      \
       >       |                   ^~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gmem.h:332:57: note: in expansion of macro '_G_NEW'
       >   332 | #define g_new0(struct_type, n_structs)                  _G_NEW (struct_type, n_structs, malloc0)
       >       |                                                         ^~~~~~
       > gda-data-model.c:2180:24: note: in expansion of macro 'g_new0'
       >  2180 |         append_types = g_new0 (GType, to_nb_cols);
       >       |                        ^~~~~~
       > /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gmem.h:102:10: note: in a call to allocation function 'g_malloc0_n' declared here
       >   102 | gpointer g_malloc0_n      (gsize         n_blocks,
       >       |          ^~~~~~~~~~~
       > make[2]: Leaving directory '/build/libgda-5.2.10/libgda'
       > make[1]: *** [Makefile:1275: all-recursive] Error 1
       > make[1]: Leaving directory '/build/libgda-5.2.10/libgda'
       > make: *** [Makefile:742: all-recursive] Error 1
       For full logs, run 'nix log /nix/store/srn63gzxdrrw52pxba2dgd22f1pl8iv1-libgda-5.2.10.drv'.
error: 1 dependencies of derivation '/nix/store/355nzdrzlc7rxqad9mq2sg04hq53vz0i-gtkd-3.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qv56dy667x1k9m01286bzzwaf0lwp06a-tilix-1.9.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bgd6sj0gr485n9n3hc3xf5g96m4cffly-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vw6738dk4n5igb2qbn2im26l4wk1bw61-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5j47a7xp348vznkb7b01a4pv9y5hc23n-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y3p9jz64sp2hs7zmcydsa7cpmsh9p1p8-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/camkpbvqb5l2xf1ys2l06b1m9j8vnpsr-nixos-system-tetrahedrite-25.05.20241229.88195a9.drv' failed to build
```
## Additional context

Manually building tilix with `nix build "nixpkgs#tilix^*" --rebuild ` gives:
```
> nix build "nixpkgs#tilix" --rebuild 
error: some outputs of '/nix/store/qv56dy667x1k9m01286bzzwaf0lwp06a-tilix-1.9.6.drv' are not valid, so checking is not possible
```
Running it before updating nixpkgs worked

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 25.05 (Warbler), 25.05.20241229.88195a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8vz84mqgnm1gz5yk7hgnnb5gir5hjxas-source`

## Notify maintainers

@jtbx
@midchildan

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369973
