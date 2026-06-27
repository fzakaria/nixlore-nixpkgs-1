From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_gnomeExtensions.pop-shell:_Keyboard_shortcuts_aren=E2=80=99?= =?utf-8?q?t_listed_in_settings?=
Date: Sat, 27 Jun 2026 00:28:22 +0000
Message-ID: <314969.c4814327226@nixpkgs.nixlore.dev>
In-Reply-To: <314969@nixpkgs.nixlore.dev>
References: <314969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314969#issuecomment-4814327226
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW https://github.com/NixOS/nixpkgs/issues/314969#issuecomment-2136412109 still works for me.

![screenshot](https://github.com/user-attachments/assets/76ee4418-d4d0-41ff-93fe-315990d47fba)

demo.nix
```nix
#!/usr/bin/env -S bash -c 'exec "$(nix-build --no-out-link -I "nixpkgs=channel:nixos-unstable" -I "nixos-config=$0" "<nixpkgs/nixos>" --attr "vm")/bin/run-nixos-vm"'
{ config, lib, pkgs, ... }:

let
  inherit (config.users) users;
  inherit (lib) mkMerge;
  inherit (lib.generators) toDconfINI;

  base = {
    virtualisation.vmVariant.virtualisation.memorySize = 2048;
    users.users.user.isNormalUser = true;
    services.displayManager.gdm.enable = true;
    services.displayManager.autoLogin.user = users.user.name;
    services.desktopManager.gnome.enable = true;
  };

  issue-314969 =
    let
      pop-shell = pkgs.gnomeExtensions.pop-shell.overrideAttrs (p: {
        postInstall = p.postInstall or "" + ''
          # Workaround for NixOS/nixpkgs#92265
          mkdir --parents "$out/share/gsettings-schemas/$name/glib-2.0"
          ln --symbolic "$out/share/gnome-shell/extensions/pop-shell@system76.com/schemas" "$out/share/gsettings-schemas/$name/glib-2.0/schemas"

          # Workaround for NixOS/nixpkgs#314969
          mkdir --parents "$out/share/gnome-control-center"
          ln --symbolic "$src/keybindings" "$out/share/gnome-control-center/keybindings"
        '';
      });
    in
    {
      # Enable Pop Shell
      environment.systemPackages = [ pop-shell ];
      services.desktopManager.gnome.extraGSettingsOverrides = toDconfINI {
        "org.gnome.shell".enabled-extensions = [ pop-shell.extensionUuid ];
      };

      # Workaround for NixOS/nixpkgs#92265
      services.desktopManager.gnome.sessionPath = [ pop-shell ];
    };
in
mkMerge [ base issue-314969 ]
```
