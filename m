From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: hints
Date: Mon, 10 Feb 2025 21:39:13 +0000
Message-ID: <376993.c2649300589@nixpkgs.nixlore.dev>
In-Reply-To: <376993@nixpkgs.nixlore.dev>
References: <376993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376993#issuecomment-2649300589
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to add `gtk-layer-shell` to `buildInputs` in the snippet above,
as well as add some auxiliary services running in the environment.

For reference, here's my working NixOS + Home-Manager + Sway + hints config:

```nix
{ config, lib, pkgs, ... }:

{
  services.gnome.at-spi2-core.enable = true;

  programs.ydotool.enable = true;
  users.users.myuser.extraGroups = [ "ydotool" ];

  home-manager.sharedModules = [ ({ config, ... }: {
    home.packages = with pkgs; [
      # From https://github.com/NixOS/nixpkgs/issues/376993#issuecomment-2615199894
      # add `gtk-layer-shell` to `buildInputs`
      (pkgs.callPackage ./hints.pkg.nix { })
      grim
    ];

    # https://github.com/AlfredoSequeida/hints/tree/main?tab=readme-ov-file#system-requirements
    home.sessionVariables = {
      ACCESSIBILITY_ENABLED = "1";
      GTK_MODULES = "gail:atk-bridge";
      OOO_FORCE_DESKTOP = "gnome";
      GNOME_ACCESSIBILITY = "1";
      QT_ACCESSIBILITY = "1";
      QT_LINUX_ACCESSIBILITY_ALWAYS_ON = "1";
    };

    # https://github.com/AlfredoSequeida/hints/wiki/Window-Manager-and-Desktop-Environment-Setup-Guide#sway
    wayland.windowManager.sway.config.input = {
      "9011:26214:ydotoold_virtual_device" = {
        accel_profile = "flat";
      };
    };

    xdg.configFile."hints/config.json".text = builtins.toJSON {
      overlay_x_offset = config.wayland.windowManager.sway.config.gaps.inner;
      overlay_y_offset = config.wayland.windowManager.sway.config.gaps.inner;
    };
  })];
}
```

The program can then be tested by running `sleep 1; hints -v` in a terminal
emulator and switching to another GUI app window.

Hints in Chrome-based (and Electron…) apps seem to only work when launched with
a special CLI flag (`chromium --force-renderer-accessibility`) despite all the
environment variables set above.

Turning that into a NixOS or HM module might be tricky as everything seems to
depend on the desktop environment or window manager…
