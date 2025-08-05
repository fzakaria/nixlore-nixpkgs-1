From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Tue, 05 Aug 2025 05:21:29 +0000
Message-ID: <402103.c3153332716@nixpkgs.nixlore.dev>
In-Reply-To: <402103@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#issuecomment-3153332716
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 3c1d6186b099969e1f9817dd9ca0711b61a69a79 `libx11: refactor, move to pkgs/by-name and rename from xorg.libX11` broke `libva-vdpau-driver` in `staging` as:

```
$ nix build --impure --expr 'with import ./. { overlays = [(final: prev: { libarchive = prev.libarchive.overrideAttrs (oa: { doCheck = false; }); })]; }; libva-vdpau-driver' -L
...
libva-vdpau-driver> checking for LIBVA_DEPS... yes
libva-vdpau-driver> checking for LIBVA_X11_DEPS... no
libva-vdpau-driver> configure: error: Package requirements (libva-x11 >= 0.31.0) were not met:
libva-vdpau-driver>
libva-vdpau-driver> No package 'libva-x11' found
libva-vdpau-driver>
libva-vdpau-driver> Consider adjusting the PKG_CONFIG_PATH environment variable if you
libva-vdpau-driver> installed software in a non-standard prefix.
libva-vdpau-driver>
libva-vdpau-driver> Alternatively, you may set the environment variables LIBVA_X11_DEPS_CFLAGS
libva-vdpau-driver> and LIBVA_X11_DEPS_LIBS to avoid the need to call pkg-config.
libva-vdpau-driver> See the pkg-config man page for more details.
error: Cannot build '/nix/store/2071ninraf9p6kzjxhr98zzby8nvcdzw-libva-vdpau-driver-0.7.4.drv'.
```
