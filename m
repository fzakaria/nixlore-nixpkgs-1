From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamlib_4: 4.6 -> 4.6.2
Date: Mon, 28 Apr 2025 16:48:59 +0000
Message-ID: <399408.c2835872704@nixpkgs.nixlore.dev>
In-Reply-To: <399408@nixpkgs.nixlore.dev>
References: <399408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399408#issuecomment-2835872704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
grig> main.c: In function 'grig_list_rigs':
grig> main.c:681:27: error: passing argument 1 of 'rig_list_foreach' from incompatible pointer type [-Wincompatible-pointer-types]
grig>   681 |         rig_list_foreach (grig_list_add, (void *) array);
grig>       |                           ^~~~~~~~~~~~~
grig>       |                           |
grig>       |                           gint (*)(struct rig_caps *, void *) {aka int (*)(struct rig_caps *, void *)}
grig> In file included from main.c:45:
grig> /nix/store/qriprdg8npxvww29y00930mpj6l0r9bg-hamlib-4.6.2/include/hamlib/rig.h:3796:18: note: expected 'int (*)(const struct rig_caps *, void *)' but argument is of type 'gint (*)(struct rig_caps *, void *)' {aka 'int (*)(struct rig_caps *, void *)'}
grig>  3796 | rig_list_foreach HAMLIB_PARAMS((int (*cfunc)(const struct rig_caps *, rig_ptr_t),
grig>       |                  ^~~~~~~~~~~~~
grig> make[2]: *** [Makefile:535: main.o] Error 1
grig> make[2]: Leaving directory '/build/source/src'
grig> make[1]: *** [Makefile:491: all-recursive] Error 1
grig> make[1]: Leaving directory '/build/source'
grig> make: *** [Makefile:400: all] Error 2
```

Seems like a different regression to me
