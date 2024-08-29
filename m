From: "cochaviz" <cochaviz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_gnomeExtensions.pop-shell:_Keyboard_shortcuts_aren=E2=80=99?= =?utf-8?q?t_listed_in_settings?=
Date: Thu, 29 Aug 2024 08:57:19 +0000
Message-ID: <314969.c2317070849@nixpkgs.nixlore.dev>
In-Reply-To: <314969@nixpkgs.nixlore.dev>
References: <314969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314969#issuecomment-2317070849
X-GitHub-Login: cochaviz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what I have now works pretty reliably, but I'm not sure whether this is the most appropriate method of fixing this. Personally, I have a hard time understanding the interactions of gsettings and NixOS, so I've resorted to hard-coding the keybindings with dconf:
```nix
# pop-shell-keybindings.nix

{
  "org/gnome/desktop/wm/keybindings" = {
    close = ["<Super>q" "<Alt>F4"];
    minimize = ["<Super>comma"];
    toggle-maximized = ["<Super>m"];
    move-to-monitor-left = [];
    move-to-monitor-right = [];
    move-to-monitor-up = [];
    move-to-monitor-down = [];
    move-to-workspace-down = [];
    move-to-workspace-up = [];
    switch-to-workspace-down = ["<Primary><Super>Down"];
    switch-to-workspace-up = ["<Primary><Super>Up"];
    switch-to-workspace-left = [];
    switch-to-workspace-right = [];
    maximize = [];
    unmaximize = [];
  };

  "org/gnome/shell/keybindings" = {
    open-application-menu = [];
    toggle-message-tray = ["<Super>v"];
    toggle-overview = [];
  };

  "org/gnome/mutter/keybindings" = {
    toggle-tiled-left = [];
    toggle-tiled-right = [];
  };

  "org/gnome/mutter/wayland/keybindings" = {
    restore-shortcuts = [];
  };

  "org/gnome/settings-daemon/plugins/media-keys" = {
    screensaver = ["<Super>Escape"];
    home = ["<Super>f"];
    www = ["<Super>b"];
    terminal = ["<Super>t"];
    email = ["<Super>e"];
    rotate-video-lock-static = [];
  };

  "org/gnome/shell/extensions/pop-shell" = {
    toggle-tiling = ["<Super>y"];
    toggle-floating = ["<Super>g"];
    tile-enter = ["<Super>Return"];
    tile-accept = ["Return"];
    tile-reject = ["Escape"];
    toggle-stacking-global = ["<Super>s"];
    pop-workspace-down = ["<Shift><Super>Down" "<Shift><Super>j"];
    pop-workspace-up = ["<Shift><Super>Up" "<Shift><Super>k"];
    pop-monitor-left = ["<Shift><Super>Left" "<Shift><Super>h"];
    pop-monitor-right = ["<Shift><Super>Right" "<Shift><Super>l"];
    pop-monitor-down = [];
    pop-monitor-up = [];
    focus-left = ["<Super>Left" "<Super>h"];
    focus-down = ["<Super>Down" "<Super>j"];
    focus-up = ["<Super>Up" "<Super>k"];
    focus-right = ["<Super>Right" "<Super>l"];
  };
}
```
I also have custom keybindings, which is why I put them in a separate file, and then combine them like this:
```nix
# gnome.nix

{ config, lib, pkgs, ... }:

let
  popOsKeybindings = import ./pop-os-keybindings.nix;
  # customKeyBindings = import ./custom-keybindings.nix;
in
  {
    dconf.settings =
      popOsKeybindings;
      # // customKeybindings
  }
```
> NOTE: To set keybindings (especially custom keybindings), make sure that there are no conflicting bindings. You can check whether any are set using, for example, `gsettings list-recursively | grep "<Super><1>"`.

**I'm not sure how to integrate this into the package, but I thought to put this here first so people can still use it**. You have to make sure that you delete any current keybindings you have. Ideally you would have them defined declaratively anyway.

Personally, I don't think this is the 'ideal' way of solving this, as we are now hard-coding their keybindings. If they change, we have to change the package. But declaring the keybindings like this does seem a more 'nix-ian' approach, and it is definitely more readable/hackable. ~Another thing that's not great is that, at least in my case, I need the `--impure` flag to be able to find the files.~

**EDIT**: Just using `//` doesn't work. If you have custom keybindings that you would like to have applied, make sure to use `lib.recursiveUpdate customKeybindings popOsKeybindings`. This merges the sets in the sets, and ensures that the `popOsKeybindings` are always present. If you would like your own keybindings to override others, just switch the arguments around.
