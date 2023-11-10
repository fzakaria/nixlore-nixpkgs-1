From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtx: unvendor hamlib
Date: Fri, 10 Nov 2023 23:19:00 +0000
Message-ID: <266355.c1806552322@nixpkgs.nixlore.dev>
In-Reply-To: <266355@nixpkgs.nixlore.dev>
References: <266355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266355#issuecomment-1806552322
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wonder what would cause the issue I'm getting then? You're using the nixpkgs flrig correct @mattmelling? It's very peculiar. 

I could probably go up to R&L tomorrow and see if I can try on a 7300 (if that's what you're using, you had mentioned it before) to see if I get the same issue with a different rig in FLRig.

FWIW this is my basic configuration.nix. Is there something different you're using? 

```
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, options, pkgs, ... }:

let 
  local-pkgs = import /home/myuseraccount/code/nixpkgs {
    config.allowInsecurePredicate = name: true;
	config.allowUnfree = true;
  };
in


{
  imports =
    [
      # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable the Desktop Environment.
  # services.xserver.displayManager.gdm.enable = true;
  # services.xserver.desktopManager.gnome.enable = true;
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;

  # Configure keymap in X11
  services.xserver = {
    layout = "us";
    xkbVariant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  sound.enable = true;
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
  users.users.myuseraccount = {
    isNormalUser = true;
    description = "My Name";
    extraGroups = [ "networkmanager" "wheel" "dialout" ];
    packages = with pkgs; [
      # put user specific packages here
    ];
  };

  # Enable automatic login for the user.
  services.xserver.displayManager.autoLogin.enable = true;
  services.xserver.displayManager.autoLogin.user = "myuseraccount";

  # Workaround for GNOME autologin: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-945091229
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with local-pkgs; [
    firefox
    wget
    git
    flrig
    fldigi
    wsjtx
    gridtracker
    tqsl
    pat
    js8call
    qsstv
    vscode
    sdrpp
    direwolf
    nixpkgs-fmt
    vscode
    gh
    gpsd
    chrony
    # yaac #installed manually for now as haven't sorted out build from source completely.
  ];



# Enable dconf (gsettings)
programs.dconf.enable = true;

# Allow openssl 1.1.1u for TQSL
nixpkgs.config.permittedInsecurePackages = [
"openssl-1.1.1u"
];

# Setup udev rules
services.udev.extraRules = ''
    SUBSYSTEM=="tty", GROUP="dialout", MODE="0660", ATTRS{product}=="CP2102N USB to UART Bridge Controller", SYMLINK+="digirig"
    SUBSYSTEM=="tty", GROUP="dialout", MODE="0660", ATTRS{product}=="u-blox 7 - GPS/GNSS Receiver", SYMLINK+="gps"
'';

# Setup GPSD rules
services.gpsd = {
  enable = true;
  nowait = true;
  devices = [ "/dev/gps" ];
};

# Setup chrony
services.chrony = {
  enable = true;
  servers = ["pool.ntp.org"];
  extraFlags = ["-r" "-s"];
  extraConfig = ''
    makestep 1 3
    refclock SHM 0 offset 0.5 delay 0.2 refid NMEA
  '';
};

# Some programs need SUID wrappers, can be configured further or are
# started in user sessions.
# programs.mtr.enable = true;
# programs.gnupg.agent = {
#   enable = true;
#   enableSSHSupport = true;
# };

# List services that you want to enable:

# Enable the OpenSSH daemon.
# services.openssh.enable = true;

# Open ports in the firewall.
# networking.firewall.allowedTCPPorts = [ 5900 ];
# networking.firewall.allowedUDPPorts = [ ... ];
# Or disable the firewall altogether.
# networking.firewall.enable = false;

# This value determines the NixOS release from which the default
# settings for stateful data, like file locations and database versions
# on your system were taken. It‘s perfectly fine and recommended to leave
# this value at the release version of the first install of this system.
# Before changing this value read the documentation for this option
# (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
system.stateVersion = "23.05"; # Did you read the comment?

}
````
