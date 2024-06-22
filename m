From: "Dokkae6949" <Dokkae6949@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: catppuccin-cursors incorrect symlinks with home-manager
Date: Sat, 22 Jun 2024 16:03:56 +0000
Message-ID: <321781.c2184083385@nixpkgs.nixlore.dev>
In-Reply-To: <321781@nixpkgs.nixlore.dev>
References: <321781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321781#issuecomment-2184083385
X-GitHub-Login: Dokkae6949
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using home-manager by settings:

```nix
let
  cursor-theme = "Catppuccin-Mocha-Dark-Cursors";
  cursor-package = pkgs.catppuccin-cursors.mochaDark;
in
{
  # ....

  home.sessionVariables = {
    # ....
    XCURSOR_THEME = cursor-theme;
    # and some other variable (similar to xcursor) for Hyprlands hyprcursor.
    # tho I don't know it's exact name and I forgot to push it to gh so I can't look it up now
  };

  home.pointerCursor = {
    name = cursor-theme;
    package = cursor-package;
    size = 24;

    x11.enable = true;
    gtk.enable = true;
  };

  gtk = {
    enable = true;
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };
  
  # ....
}
```
