From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox ignores value of widget.use-xdg-desktop-portal.file-picker
Date: Mon, 10 Feb 2025 02:42:17 +0000
Message-ID: <318109.c2646796930@nixpkgs.nixlore.dev>
In-Reply-To: <318109@nixpkgs.nixlore.dev>
References: <318109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318109#issuecomment-2646796930
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having kinda odd issues as well but I haven't touched my config in a while

https://github.com/user-attachments/assets/d4648c4b-2e19-47b7-a8f1-9577beb739ee

File picker isn't working at all for me even though I have the following set:

```nix
{pkgs, ...}: {
  xdg.portal = {
    xdgOpenUsePortal = true;
    enable = true;
    configPackages = [pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-kde pkgs.xdg-desktop-portal-hyprland];
    config = {
      common = {
        default = [
          "hyprland;gtk"
        ];
        "org.freedesktop.impl.portal.FileChooser" = [
          "kde"
        ];
      };
    };
  };

  # Fix for https://github.com/NixOS/nixpkgs/issues/189851
  systemd.user.extraConfig = ''
    DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
  '';
}
```
And I have tried setting it only for Hyprland too
