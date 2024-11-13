From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct custom palette not being applied in dolphin
Date: Wed, 13 Nov 2024 18:04:05 +0000
Message-ID: <355602.c2474367140@nixpkgs.nixlore.dev>
In-Reply-To: <355602@nixpkgs.nixlore.dev>
References: <355602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355602#issuecomment-2474367140
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yup, im using `kdePackages.dolphin`

ive used plasma6 setting to set dolphin themes but that still does not work
the color theme only uses the default breeze theme
also when i set via qt6ct the theme is applied and the removed on new dolphin startup


https://github.com/user-attachments/assets/263be426-d683-4f2c-9dff-43cf1c140b4f


```nix
  theme.catppuccin.kde.enable = true;
  qt = {
    enable = true;
    style.package = with pkgs; [
      lightly-boehs
      self.packages.${pkgs.system}.lightly-qt6
    ];
    platformTheme.name = "qtct";
    kde.settings.kdeglobals.General.TerminalApplication = "kitty";
    kde.settings.kdeglobals.Icons.Theme = config.gtk.iconTheme.name;
  };
  home.packages = with pkgs.kdePackages; [
    dolphin
    # https://invent.kde.org/frameworks/kimageformats
    kimageformats # avif, xcf, jxl
    # https://apps.kde.org/kdegraphics_thumbnailers/
    kdegraphics-thumbnailers # PS, PDF, RAW, mobi, blender
    ffmpegthumbs # video thumbnails
    qtimageformats # for webp thumbnails
  ];

```
https://gist.github.com/zspher/56d131771cf091fffb7cdbfa609e90c9
