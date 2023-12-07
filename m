From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Thu, 07 Dec 2023 16:48:26 +0000
Message-ID: <262424.c1845687891@nixpkgs.nixlore.dev>
In-Reply-To: <262424@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#issuecomment-1845687891
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works well enough on my GNOME setup, but Wayland on Sway should probably support `NIXOS_OZONE_WL`.
I managed to make it work like so:
```nix
{pkgs ? import (fetchTarball "https://github.com/MikaelFangel/nixpkgs-upstream/archive/update-nwjs.tar.gz") {}}:
pkgs.nwjs.overrideAttrs (oldAttrs: {
  buildInputs =
    (oldAttrs.buildInputs or [])
    ++ [
      (pkgs.wrapGAppsHook.override {
        makeWrapper = pkgs.makeWrapper;
      })
    ];
  preFixup = ''
    gappsWrapperArgs+=(
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
    )
  '';
})
```

Without overriding makeWrapper, I get an error like
```
[1207/174457.298986:ERROR:zip.cc(179)] Cannot open '/home/winston/${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform-hint=auto': FILE_ERROR_NOT_FOUND: No such file or directory (2)
```

I looked to [Signal](https://github.com/NixOS/nixpkgs/blob/ec1bb8495034086a7ddda26aefc0302feb08f510/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix#L82) for a workaround.

Just using `makeWrapper` leads to `./result/bin/nw: error while loading shared libraries: libgobject-2.0.so.0: cannot open shared object file: No such file or directory`, so I assume `wrapGAppsHook` is needed.
