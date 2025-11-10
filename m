From: "joshbuker" <joshbuker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_gnomeExtensions.pop-shell:_Keyboard_shortcuts_aren=E2=80=99?= =?utf-8?q?t_listed_in_settings?=
Date: Mon, 10 Nov 2025 02:26:56 +0000
Message-ID: <314969.c3509167490@nixpkgs.nixlore.dev>
In-Reply-To: <314969@nixpkgs.nixlore.dev>
References: <314969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314969#issuecomment-3509167490
X-GitHub-Login: joshbuker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be posting a more comprehensive guide soon™, in the meantime, this is the majority of the configuration needed to get pop shell working:

Pop Shell - Home Manager Config
To be imported in your _home-manager_ configuration, not standard Nix configuration:
```nix
{ lib, ... }:

with lib.hm.gvariant; # Use this namespace through entire file

{
  dconf.settings = {
    # Several of the default keybindings for GNOME conflict with Pop Shell
    # keybindings, so we need to override those to `[]` to disable them.

    "org/gnome/desktop/wm/keybindings" = {
      close = lib.mkDefault ["<Super>q" "<Alt>F4"];
      minimize = lib.mkDefault ["<Super>comma"];
      toggle-maximized = lib.mkDefault ["<Super>m"];
      move-to-monitor-left = lib.mkDefault [];
      move-to-monitor-right = lib.mkDefault [];
      move-to-monitor-up = lib.mkDefault [];
      move-to-monitor-down = lib.mkDefault [];
      move-to-workspace-down = lib.mkDefault [];
      move-to-workspace-up = lib.mkDefault [];
      switch-to-workspace-down = lib.mkDefault ["<Ctrl><Super>Down"];
      switch-to-workspace-up = lib.mkDefault ["<Ctrl><Super>Up"];
      switch-to-workspace-left = lib.mkDefault [];
      switch-to-workspace-right = lib.mkDefault [];
      maximize = lib.mkDefault [];
      unmaximize = lib.mkDefault [];
    };

    "org/gnome/shell/keybindings" = {
      open-application-menu = lib.mkDefault [];
      toggle-message-tray = lib.mkDefault ["<Super>v"];
      toggle-overview = lib.mkDefault [];
    };

    "org/gnome/mutter/keybindings" = {
      toggle-tiled-left = lib.mkDefault [];
      toggle-tiled-right = lib.mkDefault [];
    };

    "org/gnome/mutter/wayland/keybindings" = {
      restore-shortcuts = lib.mkDefault [];
    };

    "org/gnome/settings-daemon/plugins/media-keys" = {
      screensaver = lib.mkDefault ["<Super>Escape"];
      home = lib.mkDefault ["<Super>f"];
      www = lib.mkDefault ["<Super>b"];
      terminal = lib.mkDefault ["<Super>t"];
      email = lib.mkDefault ["<Super>e"];
      rotate-video-lock-static = lib.mkDefault [];
    };

    "org/gnome/shell/extensions/pop-shell" = {
      toggle-tiling = lib.mkDefault ["<Super>y"];
      toggle-floating = lib.mkDefault ["<Super>g"];
      tile-enter = lib.mkDefault ["<Super>Return"];
      tile-accept = lib.mkDefault ["Return"];
      tile-reject = lib.mkDefault ["Escape"];
      toggle-stacking-global = lib.mkDefault ["<Super>s"];
      pop-workspace-down = lib.mkDefault ["<Shift><Super>Down" "<Shift><Super>j"];
      pop-workspace-up = lib.mkDefault ["<Shift><Super>Up" "<Shift><Super>k"];
      pop-monitor-left = lib.mkDefault ["<Shift><Super>Left" "<Shift><Super>h"];
      pop-monitor-right = lib.mkDefault ["<Shift><Super>Right" "<Shift><Super>l"];
      pop-monitor-down = lib.mkDefault [];
      pop-monitor-up = lib.mkDefault [];
      focus-left = lib.mkDefault ["<Super>Left" "<Super>h"];
      focus-down = lib.mkDefault ["<Super>Down" "<Super>j"];
      focus-up = lib.mkDefault ["<Super>Up" "<Super>k"];
      focus-right = lib.mkDefault ["<Super>Right" "<Super>l"];
    };

    # Enable tiling and window hints by default
    "org/gnome/shell/extensions/pop-shell" = {
      active-hint = lib.mkDefault true;
      tile-by-default = lib.mkDefault true;
    };

    # This is the config on pop os for using the launcher on super, but doesn't work on nix
    # "org/gnome/shell/extensions/pop-cosmic" = {
    #   overlay-key-action = "LAUNCHER";
    # };

    "org/gnome/shell/extensions/dash-to-dock" = {
      background-color = lib.mkDefault "rgb(36,31,49)";
      background-opacity = lib.mkDefault 0.8; # Semi-transparent dock
      transparency-mode = lib.mkDefault "FIXED";
      hot-keys = lib.mkDefault false; # Overlaps with Pop Shell hotkeys
      multi-monitor = lib.mkDefault true; # Enable dock on all monitors
    };

    "org/gnome/shell/extensions/vertical-workspaces" = {
      # I thought workspace wrapping would be nice, but it was annoying
      ws-switcher-wrap-around = lib.mkDefault false;
    };

    "org/gnome/shell" = {
      # Enabled Extensions
      enabled-extensions = lib.mkDefault [
        "appindicatorsupport@rgcjonas.gmail.com"
        "dash-to-dock@micxgx.gmail.com"
        "pop-shell@system76.com"
        "vertical-workspaces@G-dH.github.com"
      ];

      welcome-dialog-last-shown-version = lib.mkDefault "48.1"; # Mute welcome dialog
    };

    "org/gnome/desktop/default-applications/terminal" = {
      exec = lib.mkDefault "ghostty"; # Use Ghostty as the default terminal
      exec-arg = lib.mkDefault "--hold"; # Keep the terminal open after command execution
    };

    "org/gnome/settings-daemon/plugins/media-keys" = {
      custom-keybindings = lib.mkDefault [
        "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
      ];
    };

    "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
      binding = lib.mkDefault "<Super>t"; # Open terminal
      command = lib.mkDefault "ghostty";
      name = lib.mkDefault "Open Terminal";
    };

    "org/gnome/desktop/interface" = {
      color-scheme = lib.mkDefault "prefer-dark"; # Prefer dark mode
      clock-format = lib.mkDefault "12h"; # Use 12-hour clock format
      clock-show-weekday = lib.mkDefault true; # Show weekday in clock
      show-battery-percentage = lib.mkDefault true; # Show battery percentage
    };

    "org/gnome/desktop/calendar" = {
      show-weekdate = lib.mkDefault true; # Show week date in calendar
    };

    "org/gtk/settings/file-chooser" = {
      clock-format = lib.mkDefault "12h"; # Use 12-hour clock format in file chooser
    };

    "org/gnome/mutter" = {
      workspaces-only-on-primary = lib.mkDefault false; # Enable workspaces on all monitors
      edge-tiling = lib.mkDefault false; # Disable edge tiling (Pop Shell handles this)
      dynamic-workspaces = lib.mkDefault true; # Enable dynamic workspaces
    };

    "org/gnome/desktop/notifications" = {
      show-in-lock-screen = lib.mkDefault true; # Show notifications on lock screen
    };

    "org/gnome/settings-daemon/plugins/power" = {
      power-button-action = lib.mkDefault "interactive"; # Shutdown on power button press
    };
  };

  # gtk = {
  #   enable = true;
  #   theme = {
  #     name = "Pop";
  #     package = pkgs.pop-gtk-theme;
  #   };
  #   iconTheme = {
  #     name = "Pop";
  #     package = pkgs.pop-icon-theme;
  #   };
  # };
}
```
Pop Shell - Nix Configuration
This is the majority of the configuration needed on the Nix side (goes in standard nix, NOT home-manager):
```nix
{ config, pkgs, ... }:

{
  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the GNOME Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Pop Shell
  environment.systemPackages = [
    pkgs.gnomeExtensions.pop-shell
    pkgs.gnomeExtensions.dash-to-dock
    pkgs.gnomeExtensions.vertical-workspaces
    pkgs.gnomeExtensions.appindicator
    pkgs.gnomeExtensions.emoji-copy
    pkgs.gnomeExtensions.notification-timeout
    pkgs.gnome-tweaks
    # pkgs.gnome-terminal # GNOME Terminal (Use Ghostty instead)
    pkgs.gnome-shell-extensions
    pkgs.pop-launcher
    pkgs.pop-gtk-theme
    pkgs.pop-icon-theme
    pkgs.pop-wallpapers
    pkgs.nautilus
    pkgs.dconf2nix
  ];

  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "ghostty";
  };

  # gnomeExtensions = pkgs.gnomeExtensions // {
  #   pop-shell = pkgs.gnomeExtensions.pop-shell.overrideAttrs (p: {
  #     postInstall = p.postInstall or "" + ''
  #       # Workaround for NixOS/nixpkgs#92265
  #       mkdir --parents "$out/share/gsettings-schemas/$name/glib-2.0"
  #       ln --symbolic "$out/share/gnome-shell/extensions/pop-shell@system76.com/schemas" "$out/share/gsettings-schemas/$name/glib-2.0/schemas"

  #       # Workaround for NixOS/nixpkgs#314969
  #       mkdir --parents "$out/share/gnome-control-center"
  #       ln --symbolic "$src/keybindings" "$out/share/gnome-control-center/keybindings"
  #     '';
  #   });
  # };

  # Workaround for NixOS/nixpkgs#92265
  services.xserver.desktopManager.gnome.sessionPath = [
    pkgs.gnomeExtensions.pop-shell
  ];
}
```
I have essentially all of Pop Shell functioning on the latest gnome, with the exception of the pop launcher not playing nicely and me not caring enough to fix it when Cosmic DE is getting closer to v1.
