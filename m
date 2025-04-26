From: "m4r1vs" <m4r1vs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rofi and rofi-wayland: Regression: Alt key not working in keybinds.
Date: Sat, 26 Apr 2025 13:58:23 +0000
Message-ID: <402031.c2832223752@nixpkgs.nixlore.dev>
In-Reply-To: <402031@nixpkgs.nixlore.dev>
References: <402031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402031#issuecomment-2832223752
X-GitHub-Login: m4r1vs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this overlay for libxkbcommon still does not work though:
```
(final: prev: {
  rofi-unwrapped = prev.rofi-unwrapped.override {
    libxkbcommon = prev.libxkbcommon.override {
      libxml2 = pkgs_063dece.libxml2;
      meson = pkgs_063dece.meson;
      ninja = pkgs_063dece.ninja;
      pkg-config = pkgs_063dece.pkg-config;
      bison = pkgs_063dece.bison;
      doxygen = pkgs_063dece.doxygen;
      xkeyboard_config = pkgs_063dece.xkeyboard_config;
      libxcb = pkgs_063dece.xorg.libxcb;
      python3 = pkgs_063dece.python3;
      libX11 = pkgs_063dece.xorg.libX11;
      xorg = pkgs_063dece.xorg;
      wayland = pkgs_063dece.wayland;
      wayland-protocols = pkgs_063dece.wayland-protocols;
      wayland-scanner = pkgs_063dece.wayland-scanner;
      testers = pkgs_063dece.testers;
    };
  };
})
```
