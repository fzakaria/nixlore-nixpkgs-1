From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg: remove legacy DDX
Date: Thu, 12 Dec 2024 13:12:48 +0000
Message-ID: <344600.c2538874207@nixpkgs.nixlore.dev>
In-Reply-To: <344600@nixpkgs.nixlore.dev>
References: <344600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344600#issuecomment-2538874207
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked out a recent commit of xorgserver where tearfree in modesetting is on by default: it's not great (some artifacts with DRI surfaces, software cursor lagging), but it's usable. I tested on both an intel HD Graphics 620 and AMD RX 480.

Here's an overlay for testing
```nix
(self: super: {
  xorg = super.xorg // {
    xorgserver = with self; stdenv.mkDerivation rec {
      name = "xorg-server-unstable";
      src = fetchurl {
        url = "https://gitlab.freedesktop.org/xorg/xserver/-/archive/0dacee6c5149b63a563e9bed63502da2e9f1ac1f/xserver-0dacee6c5149b63a563e9bed63502da2e9f1ac1f.tar.gz";
        hash = "sha256-+K0tRF6QBjwteNaF8hWK6x4HGFRVY8OYByDHix31UX4=";
      };
      nativeBuildInputs = [ pkg-config meson ninja ];
      buildInputs = with xorg; [
        xorgproto xtrans libxshmfence
        pixman xkbcomp libxkbfile libXfont2
        dbus systemd fontutil libxcvt
        mesa libGL libdrm libX11 libtirpc
        libepoxy libXau openssl libXdmcp
        xcbutil xcbutilrenderutil xcbutilwm
        xcbutilimage xcbutilkeysyms
        libpciaccess
      ];
      mesonFlags = [
        "-Dxephyr=true"
        "-Ddefault_font_path="
        "-Dxcsecurity=true"
        "-Dglamor=true"
        "-Dxwayland=false"
        "-Dxkb_bin_dir=${xorg.xkbcomp}/bin"
        "-Dxkb_dir=${xorg.xkeyboardconfig}/share/X11/xkb"
        "-Dxkb_output_dir=$out/share/X11/xkb/compiled"
        "-Dlog_dir=/var/log"
      ];
    };
  };

})
```
If mesa continues the carnage of the xf86-video drivers before the release, we could switch xorgserver to an "-unstable" version or package it separately and add a `services.xserver.package` option.
