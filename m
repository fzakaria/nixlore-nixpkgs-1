From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 24.3.1
Date: Sat, 07 Dec 2024 13:29:16 +0000
Message-ID: <342794.c2525113815@nixpkgs.nixlore.dev>
In-Reply-To: <342794@nixpkgs.nixlore.dev>
References: <342794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342794#issuecomment-2525113815
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that d209d800b7df2d4b05ea1266b14a47cba5da129b `treewide: mesa -> libgbm (where appropriate)` broke `xwayland` build in `staging` and `staging-next` as:

```
$ nix build --no-link -f. -L xwayland
...
xwayland> Run-time dependency dri found: NO (tried pkgconfig)
xwayland> include/meson.build:9:10: ERROR: Dependency "dri" not found, tried pkgconfig
xwayland> A full log can be found at /build/xwayland-24.1.4/build/meson-logs/meson-log.txt
```
