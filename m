From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winePackages.{stable,unstable,staging,wayland}: * -> 10.0
Date: Thu, 23 Jan 2025 21:22:40 +0000
Message-ID: <376220.c2611044473@nixpkgs.nixlore.dev>
In-Reply-To: <376220@nixpkgs.nixlore.dev>
References: <376220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376220#issuecomment-2611044473
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still in the middle of building all dependent packages with `nixpkgs-review`, but it looks like airwave is currently failing, trying to apply the patch for `wine-xembed`. @michalrus

```
> nix log /nix/store/b34m5r518bhk9r2jpa66d6iqhfx4jvzl-wine-wow-10.0.drv
unpacking source archive /nix/store/j4hjkzmk1dxvr6v579i652m66w3d8b46-wine-10.0.tar.xz
source root is wine-10.0
setting SOURCE_DATE_EPOCH to timestamp 1737477736 of file "wine-10.0/tools/wrc/wrctypes.h"
applying patch /nix/store/kj6d5f41h1wnngxhvz9l8qxyh4nj5i8d-source/fix-xembed-wine-windows.patch
patching file dlls/winex11.drv/event.c
Hunk #1 FAILED at 1036.
1 out of 1 hunk FAILED -- saving rejects to file dlls/winex11.drv/event.c.rej
patching file dlls/winex11.drv/window.c
Hunk #1 FAILED at 1131.
1 out of 1 hunk FAILED -- saving rejects to file dlls/winex11.drv/window.c.rej
```

I don't think it should block merging this PR though, since it's using a custom build of wine specifically for airwave.
