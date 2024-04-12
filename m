From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Fri, 12 Apr 2024 18:56:26 +0000
Message-ID: <274129.c2052331129@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-2052331129
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make settings work, I had to add `gjs` to `environment.systemPackages`. NOw settings don't show any error but nothing appear on desktop still (even after reboot).
I read on gitlab that I should also add
```
  services.xserver.desktopManager.gnome.extraGSettingsOverridePackages = with pkgs; [
    gnome.nautilus # needed for gtk4-desktop-icons-ng-ding gnome extension
    #gnome.mutter # should not be needed
    #gtk4 # should not be needed
  ];
```
but it didn't help neither. Should I uncomment `gnome.mutter` and `gtk4`?
