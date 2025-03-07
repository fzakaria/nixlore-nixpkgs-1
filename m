From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: copasi
Date: Fri, 07 Mar 2025 06:46:17 +0000
Message-ID: <387624.c2705661957@nixpkgs.nixlore.dev>
In-Reply-To: <387624@nixpkgs.nixlore.dev>
References: <387624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387624#issuecomment-2705661957
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wth. I struggled with xcb error and with one step copasi worked in nixos itself.
Damn this feeling of struggling a day with it, and suddenly it works next day with simple change.

Looking at the aur build [PKGBUILD](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=copasi-bin), I wondered how it worked.

Then simply I removed `rm share/copasi/lib/libfreetype.so.6`

Then it worked!

Given that libraries like libgl, libz... are installed in `NIX_LD_LIBRARY_PATH` using nix-ld

I had included so many in shell.nix

```nix
      stdenv.cc.cc
      libz libuuid krb5 libgssglue e2fsprogs
      sozi
    xorg.libXcomposite
    xorg.libXtst xorg.libxcb
    xorg.libXrandr
    xorg.libXext
    xorg.libX11
    xorg.libXfixes
      xorg.libxcb xorg.xcbutilwm xorg.xcbutilimage xorg.xcbutilkeysyms xorg.xcbutilrenderutil xcb-util-cursor
      xorg.libXmu xorg.libXt xorg.libXi
      # libpng15
      freetype xorg.libXrender fontconfig
      libGL libGLU
      zstd openssl glib libxkbcommon dbus
      gtk2-x11 via

```
