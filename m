From: "Julinuv" <Julinuv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: expected a set but found a list
Date: Thu, 02 Jan 2025 23:55:18 +0000
Message-ID: <370426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370426
X-GitHub-Login: Julinuv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to upgrade from 24.05 to 24.11 but always get this error: expected a set but found a list.
I don't know where i could go wrong since it's seem pretty straightforward to update.
here what i do.
sudo nix-channel --add https://channels.nixos.org/nixos-24.11 nixos
sudo nix-channel --list (to verify its there with my unstable)
sudo nixos-rebuild switch --upgrade

I heard maybe it has to do with hyprland so in case i'll show my config.

 ```{ config, pkgs, ... }:

let
    unstable = import <unstable> {};
in {

#{ # A Remettre si jenleve les unstable build (avant enleve les package unstable)
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/Toronto";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_CA.UTF-8";

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable Login Launcher.
  services.displayManager.sddm.enable = true;

  # Enable Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Enable Hyprland
  programs.hyprland = {
    enable = true;
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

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
    jack.enable = true;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.boris = {
    isNormalUser = true;
    description = "Boris";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    ];
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Steam
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
  };
  programs.nix-ld = { enable = true; libraries = pkgs.steam-run.fhsenv.args.multiPkgs pkgs; }; # Quasi totaliter des binary de steam


  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim
    wget
    kitty # hyprland en a besoin
    unstable.ghostty
    fish
    yazi
    #macchina il faudrait le configurer pour meilleur look
    neofetch
    tlrc
    lshw
    librewolf-unwrapped
    steam
    steam-run
    heroic
    unstable.freecad-wayland
    gimp
    openvpn3
    protonmail-desktop
    btop
    home-manager
    lm_sensors
    protonup-qt
    swww
    ags
    waybar
    waypaper
    unstable.asusctl
    unstable.qidi-slicer-bin

  # Wine and Wine Trick
    # support both 32- and 64-bit applications
    wineWowPackages.stable
    # support 32-bit only
    wine
    # support 64-bit only
    (wine.override { wineBuild = "wine64"; })
    # support 64-bit only
    wine64
    # wine-staging (version with experimental features)
    wineWowPackages.staging
    # winetricks (all versions)
    winetricks
    # native wayland support (unstable)
    wineWowPackages.waylandFull
    #Test wineGE et driver vulkan
   # wine-ge
    dxvk
    vkd3d
  ];

  # test pour appimage selon gemini
  #boot.binfmt.registrations.appimage = {
  #wrapInterpreterInShell = false;
  #interpreter = "${pkgs.appimage-run}/bin/appimage-run";
  #recognitionType = "magic";
  #offset = 0;
  #mask = '\xff\xff\xff\xff\x00\x00\x00\x00\xff\xff\xff';
  #magicOrExtension = '\x7fELF.... AI\x02';
  #};

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
   programs.mtr.enable = true;
   programs.gnupg.agent = {
     enable = true;
     enableSSHSupport = true;
   };

  # Neovim and Config
  programs.neovim = {
  enable = true;
  # defaultEditor = true;
  viAlias = true;
  vimAlias = true;
  configure = {
    customRC = ''
      set number
      set cc=80
      set list
      set listchars=tab:→\ ,space:·,nbsp:␣,trail:•,eol:¶,precedes:«,extends:»
      if &diff
        colorscheme blue
      endif
    '';
    packages.myVimPackage = with pkgs.vimPlugins; {
      start = [ ctrlp ];
      };
    };
  };

  # Nvidia drivers
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;

  # Load nvidia driver for Xorg and Wayland
  services.xserver.videoDrivers = ["nvidia"];

  hardware.nvidia = {

    # Modesetting is required.
    modesetting.enable = true;

    # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
    # Enable this if you have graphical corruption issues or application crashes after waking
    # up from sleep. This fixes it by saving the entire VRAM memory to /tmp/ instead
    # of just the bare essentials.
    powerManagement.enable = false;

    # Fine-grained power management. Turns off GPU when not in use.
    # Experimental and only works on modern Nvidia GPUs (Turing or newer).
    powerManagement.finegrained = false;

    # Use the NVidia open source kernel module (not to be confused with the
    open = false;

    # Enable the Nvidia settings menu,
        # accessible via `nvidia-settings`.
    nvidiaSettings = true;

  };

  # USB Auto Mount
  services.devmon.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;


  system.stateVersion = "24.05"; # Do not change

} ```
and if needed here is the full error

"error:
       … while calling the 'head' builtin
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:1:35741:
       … while evaluating the attribute 'value'
         at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:1:33591:
       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `system.systemBuilderArgs':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/activation/activatable-system.nix':

       … while evaluating the option `system.activationScripts.etc.text':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc-activation.nix':

       … while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix':

       … while evaluating the option `environment.etc.dbus-1.source':

       … while evaluating the option `programs.nix-ld.libraries':

       … while evaluating definitions from `/etc/nixos/configuration.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a list: [ "-e" /nix/store/flxmh5878l4x6a782r122yslgypb9p94-nixos-24.11/nixos/pkgs/stdenv/generic/default-builder.sh ]"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370426
