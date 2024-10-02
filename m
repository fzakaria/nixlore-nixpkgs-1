From: "gallexme" <gallexme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wayland: add gtk portal to all applicable compositors
Date: Wed, 02 Oct 2024 11:32:27 +0000
Message-ID: <342646.c2388421583@nixpkgs.nixlore.dev>
In-Reply-To: <342646@nixpkgs.nixlore.dev>
References: <342646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342646#issuecomment-2388421583
X-GitHub-Login: gallexme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having both gnome + hyprland enabled causes 
```nix
outputs.nixosConfigurations.moot-pc.config.xdg.portal.extraPortals
[
  «derivation /nix/store/v04z3wqji8na8vdb749glh944jwcw1s7-xdg-desktop-portal-gnome-46.2.drv»
  «derivation /nix/store/jiv5f9bcv5qgchr8k3ykppwvlb9r10ix-xdg-desktop-portal-gtk-1.15.1.drv»
  «derivation /nix/store/x5pbssd6a9dxn2yj3m8vf3nhgyfjn9z3-gnome-keyring-46.2.drv»
  «derivation /nix/store/4kcmjgvs32lshmr57fgmrjkwy8yx1hin-xdg-desktop-portal-hyprland-1.3.6+date=2024-09-28_7e500e6.drv»
  «derivation /nix/store/q3diw8lfynliqwh3ji68fkh05vkdf40r-xdg-desktop-portal-gtk-1.15.1.drv»
]
```
and thereby breaking current builds 
```
error: builder for '/nix/store/0winblydr01ml98jiivsp6izbmvhi2ds-user-units.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/f7i38bxf8fwwc111sh3c129p8l1z53j4-user-units/xdg-desktop-portal-gtk.service': File exists
```
perhaps it should make sure that it won't add existing portals
