From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gnomeExtensions.gtk4-desktop-icons-ng-ding` broken on NixOS 23.11
Date: Fri, 12 Apr 2024 20:44:56 +0000
Message-ID: <274129.c2052504222@nixpkgs.nixlore.dev>
In-Reply-To: <274129@nixpkgs.nixlore.dev>
References: <274129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274129#issuecomment-2052504222
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is how I installed it : 
```
{ config, pkgs, lib, inputs, ... }:
  environment.systemPackages = with pkgs; [
    gnomeExtensions.gtk4-desktop-icons-ng-ding
    gjs # needed for gtk4-desktop-icons-ng-ding
  ];
```
and I tried with that also, but now it's commented and I don't see the difference : 
```
#  services.xserver.desktopManager.gnome.extraGSettingsOverridePackages = with pkgs; [
#    gnome.nautilus # needed for gtk4-desktop-icons-ng-ding gnome extension
    #gnome.mutter # should not be needed
    #gtk4 # should not be needed
#  ];
```
