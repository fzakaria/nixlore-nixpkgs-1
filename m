From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.vhba: 20211218 -> 20240202
Date: Sun, 21 Apr 2024 17:52:09 +0000
Message-ID: <305046.c2068147789@nixpkgs.nixlore.dev>
In-Reply-To: <305046@nixpkgs.nixlore.dev>
References: <305046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305046#issuecomment-2068147789
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested out this pull request on NixOS 23.11, and it worked. Here’s my `configuration.nix`:
```nix
# 🅭🄍1.0 This file is dedicated to the public domain using the CC0 1.0 Universal Public Domain Dedication <https://creativecommons.org/publicdomain/zero/1.0/>.
{ pkgs, config, ... }:
{
  imports = [ ./hardware-configuration.nix ];
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };
  services.xserver = {
    enable = true;
    desktopManager.plasma5.enable = true;
    displayManager.sddm.enable = true;
  };
  users.users.jayman = {
    isNormalUser = true;
    extraGroups = [
      config.programs.cdemu.group
      "wheel"
    ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILWQkgb4A4mvzHeXAm6ghxfknl15cttipb56qP0IpBlj Jason-Desktop-Linux"
    ];
  };
  system.stateVersion = "23.11";

  boot.kernelPackages = pkgs.linuxPackages_latest;
  programs.cdemu = {
    enable = true;
    gui = true;
  };
}
```
After building that configuration, I was able to successfully mount and browse an ISO using gCDEmu.
