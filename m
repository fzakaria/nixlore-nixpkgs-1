From: "fabian-mv" <fabian-mv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing icons in Gajim
Date: Mon, 06 Jan 2025 03:56:47 +0000
Message-ID: <330506.c2572229550@nixpkgs.nixlore.dev>
In-Reply-To: <330506@nixpkgs.nixlore.dev>
References: <330506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330506#issuecomment-2572229550
X-GitHub-Login: fabian-mv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

imo this is not a bug, i have the following config for graphical stuff on my home manager:

```
    gtk = {
        enable = true;

        iconTheme = {
          name = "Papirus-Dark";
          package = pkgs.papirus-icon-theme;
        };
        theme = {
          package = pkgs.materia-theme;
          name = "Materia-dark";
        };

        gtk2.extraConfig = ''
          gtk-toolbar-style=GTK_TOOLBAR_BOTH_HORIZ
          gtk-menu-images=1
          gtk-button-images=1
        '';

        gtk3.extraConfig = {
          gtk-application-prefer-dark-theme = 1;
        };
        gtk4.extraConfig = {
          gtk-application-prefer-dark-theme = 1;
        };
      };


      home.sessionVariables = {
        # Use gtk in jvm apps
        _JAVA_OPTIONS = concatStringsSep " " [
          "-Dawt.useSystemAAFontSettings=on"
          "-Dswing.aatext=true"
          "-Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel"
          "-Dswing.crossplatformlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel"
        ];
      };
```
and all icons display correctly
