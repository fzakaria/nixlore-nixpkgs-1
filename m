From: "SakulK" <SakulK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: unstable-2023-05-28 -> 0-unstable-2024-06-12
Date: Mon, 24 Jun 2024 11:11:12 +0000
Message-ID: <319517.c2186315699@nixpkgs.nixlore.dev>
In-Reply-To: <319517@nixpkgs.nixlore.dev>
References: <319517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319517#issuecomment-2186315699
X-GitHub-Login: SakulK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this version update broke the theme for me. I think it's because https://github.com/Fausto-Korpsvart/Gruvbox-GTK-Theme/commit/ac348787865af500c300785a1c05f37d44a7f2e3 removed actual themes from the `/themes` folder and introduced some build scripts. This is how I use the theme with home-manager:
```
gtk = {
  enable = true;
  theme = {
    package = pkgs.gruvbox-gtk-theme;
    name = "Gruvbox-Dark-BL-LB";
  };
};
```
and here's how the two package versions look in nix store:
```
/nix/store λ ls snrva6chrdrbn65qmr9q0js3yjg7qxap-gruvbox-gtk-theme-unstable-2023-05-28/share/themes
Gruvbox-Dark-B  Gruvbox-Dark-B-LB  Gruvbox-Dark-BL  Gruvbox-Dark-BL-LB

/nix/store λ ls pgs6ng54kndc5vmqdhrg7sbvrycyha3i-gruvbox-gtk-theme-0-unstable-2024-06-12/share/themes
build.sh  gtkrc.sh  install.sh  src
```
