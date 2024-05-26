From: "fmckeogh" <fmckeogh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox
Date: Sun, 26 May 2024 17:17:14 +0000
Message-ID: <300483.c2132290724@nixpkgs.nixlore.dev>
In-Reply-To: <300483@nixpkgs.nixlore.dev>
References: <300483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300483#issuecomment-2132290724
X-GitHub-Login: fmckeogh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm afraid I'm still experiencing this issue even though the changes landed in `nix-unstable`. Would anyone mind taking a look at my (shortened for brevity) `configuration.nix` to see what I did wrong? Thanks!
```nix
{ config, pkgs, ... }:

let unstable-pkgs = import <nixos-unstable> { };
in {
  disabledModules = [
    "virtualisation/virtualbox-host.nix"
  ];

  imports = [
    ./hardware-configuration.nix
    # Use unstable channel VirtualBox
    <nixos-unstable/nixos/modules/virtualisation/virtualbox-host.nix>
  ];

  virtualisation.virtualbox.host = {
    enable = true;
    package = unstable-pkgs.virtualbox;
    enableExtensionPack = true;
    enableWebService = true;
    headless = true;
  };
  users.extraGroups.vboxusers.members = [ "ferdia" ];

  nixpkgs = { config.allowUnfree = true; };

  system.stateVersion = "23.11"; # Did you read the comment?
}
```
