From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM fails to launch Plasma wayland session
Date: Tue, 12 Nov 2024 22:37:54 +0000
Message-ID: <355533.c2471734935@nixpkgs.nixlore.dev>
In-Reply-To: <355533@nixpkgs.nixlore.dev>
References: <355533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355533#issuecomment-2471734935
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had problem with plasma 6 solution was:
Migrate from stable to unstable channel

Here is my working config

```
kcynk@nixos:~/Documents/Containers/Whisper]$ cat /etc/nixos/configuration.nix 
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Disable ping
  boot.kernel.sysctl."net.ipv4.icmp_echo_ignore_all" = "1";

  # Disable IPv6
  boot.kernel.sysctl."net.ipv6.conf.all.disable_ipv6" = "1";
  boot.kernel.sysctl."net.ipv6.conf.lo.disable_ipv6" = "1";
  boot.kernel.sysctl."net.ipv6.conf.enp0s31f6_ipv6" = "1";
  boot.kernel.sysctl."net.ipv6.conf.wlp0s20f3_ipv6" = "1";
  boot.kernel.sysctl."net.ipv6.conf.docker0_ipv6" = "1";

  # Hostname
  networking.hostName = "nixos"; # Define your hostname.

  # Enable networking
  networking.networkmanager.enable = true;

  # Hosts
  networking.extraHosts =
  ''
    192.168.122.36 al8-master1.centrum.ldap
    192.168.122.37 al8-master2.centrum.ldap
    192.168.122.11 al8-worker1.centrum.ldap
    192.168.122.168 al8-worker2.centrum.ldap
  '';

  # Set your time zone.
  time.timeZone = "Europe/Warsaw";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "pl_PL.UTF-8";
    LC_IDENTIFICATION = "pl_PL.UTF-8";
    LC_MEASUREMENT = "pl_PL.UTF-8";
    LC_MONETARY = "pl_PL.UTF-8";
    LC_NAME = "pl_PL.UTF-8";
    LC_NUMERIC = "pl_PL.UTF-8";
    LC_PAPER = "pl_PL.UTF-8";
    LC_TELEPHONE = "pl_PL.UTF-8";
    LC_TIME = "pl_PL.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
 # services.xserver.desktopManager.plasma5.enable = true;
  services.displayManager.defaultSession = "plasma";
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.desktopManager.plasma6.enableQt5Integration = false;


  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "pl";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "pl2";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.kcynk = {
    isNormalUser = true;
    description = "xyz";
    extraGroups = [ "networkmanager" "wheel" "docker" "libvirtd" ];
    packages = with pkgs; [ kate ];
  };

  # Enable automatic login for the user.
  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "kcynk";

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Exclude software
  environment.plasma6.excludePackages = with pkgs.libsForQt5; [ plasma-browser-integration oxygen elisa ];

  # Disable xterm
  services.xserver.excludePackages = [ pkgs.xterm ];
  services.xserver.desktopManager.xterm.enable = false;

  # Docker
  virtualisation.docker.enable = true;
 
  # Libvirt + virt-manager
  virtualisation.libvirtd.enable = true;
 # virtualisation.libvirtd.hooks.network = {   };
  programs.virt-manager.enable = true;

  # Install software
  environment.systemPackages = with pkgs; [ 
    vim 
    foliate 
    keepassxc 
    git  
    ticktick 
    libreoffice-qt6-fresh 
    sshpass 
    ansible_2_16
  ];

  # Version
  system.stateVersion = "24.11"; # Did you read the comment?

}
``
