From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Wed, 05 Feb 2025 14:52:30 +0000
Message-ID: <274554.c2637079431@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2637079431
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my config to get dark mode on all gtk apps on hyprland.

It uses the default `libadwaita` theme as opposed to installing the legacy `Adwaita-dark` from the `gnome-themes-extra` package. I believe this means I can now use the new accent-color setting? Not been brave enough to try that yet :)

In home manager config:

```nix
dconf.settings = {
  "org/gnome/desktop/interface" = {
    color-scheme = "prefer-dark";
  };
};

gtk = {
  gtk3 = {
    extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  gtk4 = {
    extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };
};
```

and in nixos config:

```nix
environment.sessionVariables = {
  ADW_DISABLE_PORTAL = "1";
};
```

Would be nice to properly configure the portal to set the right theme but the environment variable works for now. It's weird because the portal is correctly setting firefox etc. to prefer dark mode, but the gnome apps themselves don't respect it. 

Should this be in the wiki?
