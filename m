From: "Bujiraso" <Bujiraso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Desktop: Display bounds broken & mouse-click completely unusable, userland entirely broken on 23.11
Date: Mon, 11 Dec 2023 14:24:00 +0000
Message-ID: <273549.c1850182991@nixpkgs.nixlore.dev>
In-Reply-To: <273549@nixpkgs.nixlore.dev>
References: <273549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273549#issuecomment-1850182991
X-GitHub-Login: Bujiraso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My configuration.nix doesn't look special at all here, but here it is.
```
{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  hardware.system76.enableAll = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "localhost";
  networking.domain = "localdomain";

  # Block tracking
  networking.extraHosts = let
    hostsPath = "https://raw.githubusercontent.com/StevenBlack/hosts/95de13f369b7d4aad49e86448ea46d61eef3ffd1/hosts";
    hostsFile = builtins.fetchurl hostsPath;
  in builtins.readFile "${hostsFile}";

  networking.networkmanager.enable = true;

  time.timeZone = "America/New York";

  i18n.defaultLocale = "en_CA.UTF-8";

  services = {
      xserver = {
        enable = true;

        desktopManager.gnome.enable = true;
        displayManager= {
          autoLogin.enable = false;
          autoLogin.user = "bujiraso";

          gdm.enable = true;
        };

        layout = "us";
        xkbVariant = "";


      };

      printing.enable = true;
      printing.drivers = [ pkgs.hplip ];

      avahi =  {
        enable = true;
        nssmdns = true;
        openFirewall = true; # for a WiFi printer
      };

      openssh.enable = true;
      openssh.openFirewall = true;

      pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;

      };

      syncthing = {
        overrideDevices = false;
        overrideFolders = false;
        openDefaultPorts = true;
      };
  };

  # SyncThing
  networking.firewall.allowedTCPPorts = [ 8384 22000 ];
  networking.firewall.allowedUDPPorts = [ 22000 21027 ];

  sound.enable = true;
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;

  users.users.bujiraso = {
    uid = 1000;
    isNormalUser = true;
    description = "bujiraso";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" ];
  };

  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    cached-nix-shell
    gnome.eog
    exfat
    file
    gnome.gnome-tweaks
    gnomeExtensions.battery-health-charging
    gnomeExtensions.gpu-profile-selector
    gparted
    nerdfonts
    ntfs3g
    spice-gtk
    system76-keyboard-configurator
    usbutils
    vim
    virtiofsd
    virt-manager
    wl-clipboard
    zip
  ];

  system.stateVersion = "23.05"; # Did you read the comment?

}
```
