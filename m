From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium does not show file dialogs under Sway
Date: Sat, 23 Nov 2024 17:53:00 +0000
Message-ID: <262286.c2495558476@nixpkgs.nixlore.dev>
In-Reply-To: <262286@nixpkgs.nixlore.dev>
References: <262286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262286#issuecomment-2495558476
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround works here too, so this was a good lead!
Based on this issue I found that `UseIn` is a deprecated property that is used as a fallback when `portals.conf` doesn't have the right configuration:

https://github.com/nixos/nixpkgs/blob/2b5ca0f433d90f3db200df8b02f8723304fe1e2b/nixos/doc/manual/release-notes/rl-2311.section.md#L97-L111

I've now configured home-manager to use `xdg.portal.config` the following:

xdg.portal.config.sway = {...}
```nix
xdg.portal = {
  enable = true;
  config.sway = {
    default = [
      "gtk"
      "wlr"
      "gnome"
    ];
  
    # Source: https://gitlab.archlinux.org/archlinux/packaging/packages/sway/-/commit/87acbcfcc8ea6a75e69ba7b0c976108d8e54855b
    "org.freedesktop.impl.portal.Inhibit" = "none";
  
    # wlr interfaces
    "org.freedesktop.impl.portal.ScreenCast" = "wlr";
    "org.freedesktop.impl.portal.Screenshot" = "wlr";
  
    # gnome-keyring interfaces
    "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
  
    # GTK interfaces
    "org.freedesktop.impl.portal.FileChooser" = "gtk";
    "org.freedesktop.impl.portal.AppChooser" = "gtk";
    "org.freedesktop.impl.portal.Print" = "gtk";
    "org.freedesktop.impl.portal.Notification" = "gtk";
    # "org.freedesktop.impl.portal.Inhibit" = "gtk";
    "org.freedesktop.impl.portal.Access" = "gtk";
    "org.freedesktop.impl.portal.Account" = "gtk";
    "org.freedesktop.impl.portal.Email" = "gtk";
    "org.freedesktop.impl.portal.DynamicLauncher" = "gtk";
    "org.freedesktop.impl.portal.Lockdown" = "gtk";
    "org.freedesktop.impl.portal.Settings" = "gtk";
    "org.freedesktop.impl.portal.Wallpaper" = "gtk";
  
    # Gnome interfaces
    # "org.freedesktop.impl.portal.Access" = "gnome";
    # "org.freedesktop.impl.portal.Account" = "gnome";
    # "org.freedesktop.impl.portal.AppChooser" = "gnome";
    "org.freedesktop.impl.portal.Background" = "gnome";
    "org.freedesktop.impl.portal.Clipboard" = "gnome";
    # "org.freedesktop.impl.portal.DynamicLauncher" = "gnome";
    # "org.freedesktop.impl.portal.FileChooser" = "gnome";
    "org.freedesktop.impl.portal.InputCapture" = "gnome";
    # "org.freedesktop.impl.portal.Lockdown" = "gnome";
    # "org.freedesktop.impl.portal.Notification" = "gnome";
    # "org.freedesktop.impl.portal.Print" = "gnome";
    "org.freedesktop.impl.portal.RemoteDesktop" = "gnome";
    # "org.freedesktop.impl.portal.ScreenCast" = "gnome";
    # "org.freedesktop.impl.portal.Screenshot" = "gnome";
    # "org.freedesktop.impl.portal.Settings" = "gnome";
    # "org.freedesktop.impl.portal.Wallpaper" = "gnome";
};
```
Now the workaround (`xdg-desktop-portal-gtk` override) isn't needed anymore.
Really wish there was a a full sway profile with all of these settings already set :sweat_smile:
