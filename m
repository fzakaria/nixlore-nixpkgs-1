From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi and rofi-wayland: Regression: Alt key not working in keybinds.
Date: Sat, 26 Apr 2025 14:06:21 +0000
Message-ID: <402031.c2832228832@nixpkgs.nixlore.dev>
In-Reply-To: <402031@nixpkgs.nixlore.dev>
References: <402031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402031#issuecomment-2832228832
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reverse does work so seems like it was either caused by the update to libxkbcommon 1.7.0 -> 1.8.1 or the removal of the patch?
```
(final: prev: {
  rofi-unwrapped = prev.rofi-unwrapped.override {
    libxkbcommon = pkgs_063dece.libxkbcommon.override {
      libxml2 = prev.libxml2;
      meson = prev.meson;
      ninja = prev.ninja;
      pkg-config = prev.pkg-config;
      bison = prev.bison;
      doxygen = prev.doxygen;
      xkeyboard_config = prev.xkeyboard_config;
      libxcb = prev.xorg.libxcb;
      python3 = prev.python3;
      libX11 = prev.xorg.libX11;
      xorg = prev.xorg;
      wayland = prev.wayland;
      wayland-protocols = prev.wayland-protocols;
      wayland-scanner = prev.wayland-scanner;
      testers = prev.testers;
    };
  };
})
```
