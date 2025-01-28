From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg session fails to launch, probably due to mesa 24.2.1 -> 24.2.2 update
Date: Tue, 28 Jan 2025 06:43:03 +0000
Message-ID: <342763.c2618053190@nixpkgs.nixlore.dev>
In-Reply-To: <342763@nixpkgs.nixlore.dev>
References: <342763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342763#issuecomment-2618053190
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@plredmond, try using this overlay, it builds an unreleased version of xorg-server where TearFree has been implemented in modsetting:
```nix
self: super: {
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
}
```
When I have some spare time I'll try to figure out what really broke the driver, since it's reportedly working in other distros.
