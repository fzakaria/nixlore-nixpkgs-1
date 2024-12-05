From: "Grraahaam" <Grraahaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dark theme in GNOME is ignored by some GTK applications on NixOS.
Date: Thu, 05 Dec 2024 18:19:04 +0000
Message-ID: <294500.c2521105930@nixpkgs.nixlore.dev>
In-Reply-To: <294500@nixpkgs.nixlore.dev>
References: <294500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294500#issuecomment-2521105930
X-GitHub-Login: Grraahaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @matj1 !

You may have found a solution since then but I've encountered the same issue and the below code fix it (no flake, no home-manager) :

```nix
{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs;[
    adw-gtk3
  ];

  # required for some apps to follow dark mode (requires the adw-gtk3 package)
  programs.dconf = {
    enable = true;
    profiles.user.databases = [{
      settings = with lib.gvariant; {
        "org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          gtk-theme = "adw-gtk3-dark";
        };
      };
    }];
  }
}
```

Or you could also set the corresponding `GTK_` environment variables too if you prefer.
