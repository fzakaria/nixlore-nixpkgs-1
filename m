From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: styluslabs-write: fails to launch on x86_64-linux
Date: Tue, 04 Nov 2025 01:49:54 +0000
Message-ID: <416488.c3483362724@nixpkgs.nixlore.dev>
In-Reply-To: <416488@nixpkgs.nixlore.dev>
References: <416488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416488#issuecomment-3483362724
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Atemu, thanks for looking into this 😃. Here is a minimal config for a vm which gives the same error for me (on an ASUS Zenbook 14 UX3405CA laptop).
```
{ config, pkgs, ... }:

{
  services.xserver.enable = true;

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = "nixos";
  
  networking.networkmanager.enable = true;

  users.users.test = {
    isNormalUser = true;
    description = "Test account";
    extraGroups = [ ];
    hashedPassword = "****************************************";
    packages = with pkgs; [
    #  thunderbird
    ];
  };

  virtualisation.vmVariant = {
  virtualisation = {
      memorySize = 4096; 
      cores = 3;         
    };
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "25.05";

}
```
(Replace ****************************************, with an appropriate hashed password).

After:
```
nix-channel --add https://channels.nixos.org/nixos-unsable nixpkgs
nix-channel --update
nix-shell -p styluslabs-write
```
This is the error I then get:

https://github.com/user-attachments/assets/40c080b5-ae76-4e18-a950-8601082e4f68
