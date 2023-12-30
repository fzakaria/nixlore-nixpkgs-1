From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosConfigurations with `environment.noXlibs` can't be built with `nixos-rebuild build-vm`
Date: Sat, 30 Dec 2023 22:45:37 +0000
Message-ID: <265675.c1872620320@nixpkgs.nixlore.dev>
In-Reply-To: <265675@nixpkgs.nixlore.dev>
References: <265675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265675#issuecomment-1872620320
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more data-point: trying to install `calibre-server` on a headless server, but it also (unconditionally) depends on `qtbase <- gtk+3 <- cairo-xlib`.

This is solved by the following override:
```
    (final: prev: {
      gtk3 = (prev.gtk3.overrideAttrs (fattr: pattr: {
        mesonFlags = pattr.mesonFlags ++ [ "-Dwayland_backend=false" ];
      })).override { x11Support = false; waylandSupport = false; xineramaSupport = false; };
    })
```
The `mesonFlags` fix is in https://github.com/NixOS/nixpkgs/pull/277807
