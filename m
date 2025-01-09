From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Thu, 09 Jan 2025 22:38:38 +0000
Message-ID: <372216.c2581377912@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2581377912
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you setting `programs.dconf.profiles.user.databases` manually @eclairevoyant?

Yes, for GTK theming. And I have to resize the file-chooser to prevent crashes in some programs (~~some browser iirc?~~ EDIT - it's from https://github.com/NixOS/nixpkgs/issues/307095#issuecomment-2081611336 though I assume it's fixed now, perhaps I can remove that bit.)

```nix
    programs = {
      dconf.profiles.user.databases = [
        {
          settings = {
            "org/gnome/desktop/interface" = {
              color-scheme = "prefer-dark";
              icon-theme = cfg.icon.name;
              gtk-theme = cfg.colors.name;
            };
            "org/gtk/settings/file-chooser" = {
              # set a reasonable default to prevent crashes
              window-size = "(-1, -1)";
            };
          };
        }
      ];
    };
```

> What is $DCONF_PROFILE set to on your system and are you setting it yourself anywhere?

It's unset.
