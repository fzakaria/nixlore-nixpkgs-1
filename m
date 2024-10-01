From: "akeeman" <akeeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome missing 'gnome-backgrounds' attribute, won't rebuild
Date: Tue, 01 Oct 2024 08:26:08 +0000
Message-ID: <344987.c2385117986@nixpkgs.nixlore.dev>
In-Reply-To: <344987@nixpkgs.nixlore.dev>
References: <344987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344987#issuecomment-2385117986
X-GitHub-Login: akeeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got this error, and used an [overlay](https://nixos.wiki/wiki/Overlays) that adds an alias to the package under `pkgs` to resolve the issue for now.

> In NixOS
> In /etc/nixos/configuration.nix, use the nixpkgs.overlays option:
```nix
{ config, pkgs, lib, ... }:
{
  # [...]
  nixpkgs.overlays = [ (final: prev: {
    gnome-backgrounds = final.gnome.gnome-backgrounds;
  }) ];
}
```
