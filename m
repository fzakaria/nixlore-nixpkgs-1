From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us support notice for wayland screensharing - no longer can screenshare.
Date: Wed, 17 Jul 2024 18:47:53 +0000
Message-ID: <322970.c2234015865@nixpkgs.nixlore.dev>
In-Reply-To: <322970@nixpkgs.nixlore.dev>
References: <322970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322970#issuecomment-2234015865
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reference files in a package path like this (just a sample - not related to this issue):

```
 gcalBashfulrobotApp = makeDesktopApp {
    name = "Apple Notes";
    url = "https://www.icloud.com/notes/";
    binary = "${pkgs.brave}/bin/brave";
    myStartupWMClass = "brave-www.icloud.com__notes_-Default";
    iconSizes = [ "32" "48" "64" "96" "128" "256" ];
    # iconSizes = [ "256" ]; # forcing large icon use
    iconPath = ./icons; # path to icons
  };
```

Note the binary path. Maybe something can be done similar.

I looked at `xdg-dektop-portal` on my system:

```
❯ exa /nix/store/g6snsx84p921m7jvg2w8ii1m89z4snjp-xdg-desktop-portal-1.18.4/libexec/
xdg-desktop-portal  xdg-desktop-portal-rewrite-launchers  xdg-desktop-portal-validate-icon  xdg-document-portal  xdg-permission-store
```

So I suspect you can use something like `"${pkgs.xdg-desktop-portal}/libexec/xdg-desktop-portal";`.
