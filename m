From: "aidanmaney" <aidanmaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Thu, 31 Oct 2024 08:00:05 +0000
Message-ID: <351516.c2449261605@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2449261605
X-GitHub-Login: aidanmaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs, ...
}: 
let
  unstable = import <nixpkgs-unstable> {
    config.allowUnfree = true;
  };
in
{
    imports = [
      # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./cachix.nix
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
    time.timeZone = "America/Los_Angeles";
  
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
  
    # Enable the GNOME Desktop Environment.
    services.xserver.displayManager.gdm.enable = true;
    services.xserver.desktopManager.gnome.enable = true;
  
    # Configure keymap in X11
    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };
  
    # Enable CUPS to print documents.
    services.printing.enable = true;

    hardware.bluetooth.enable = true;
    hardware.bluetooth.settings = { General = { ControllerMode = "bredr";};};
    systemd.services.bluetooth.serviceConfig.ExecStart = [
    ""
    "${pkgs.bluez}/libexec/bluetooth/bluetoothd --noplugin=sap,avrcp"
    ];

    # Enable sound with pipewire.
    hardware.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true; 
      # If you want to use JACK applications, uncomment this
      #jack.enable = true;
  
      # use the example session manager (no others are packaged yet so this is enabled by default,
      # no need to redefine it in your config for now)
      #media-session.enable = true;
    };
    systemd.user.services.pipewire-pulse.path = [ pkgs.pulseaudio ];
  
    # Enable touchpad support (enabled default in most desktopManager).
    # services.xserver.libinput.enable = true;
  
    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.aidan = {
      isNormalUser = true;
      description = "Aidan Maney";
      extraGroups = [
        "networkmanager"
        "wheel"
      ];
      packages = with pkgs; [
        #  thunderbird
      ];
      shell = pkgs.fish;
    };
  
    # List packages installed in system profile. To search, run:
    # $ nix search wget
    environment.systemPackages = [
    unstable.vim
    unstable.sudo
    unstable.espeak
    unstable.speechd
    unstable.wget
    unstable.fish
    unstable.atuin
    unstable.direnv
    unstable.gh
    unstable.wireplumber
    unstable.hyfetch
    unstable.pipewire
    unstable.liquidctl
    unstable.nodejs_22
    unstable.csharpier
    unstable.iosevka
    unstable.kitty
    unstable.netcoredbg
    unstable.omnisharp-roslyn
    unstable.fsautocomplete
    unstable.yubikey-agent
    unstable.yubico-pam
    unstable.yubikey-manager
    unstable.pam_u2f
    unstable.bluez
    unstable.gnupg
    unstable.yubioath-flutter
    unstable.nil
    unstable.fishPlugins.tide
    unstable.prismlauncher
    unstable.zulip
    unstable.steam
    unstable.nixd
    unstable.nix-direnv
    unstable.appimage-run
    unstable.gamescope
    unstable.arrpc
    unstable.marksman
    unstable.fzf
    unstable.cachix
    unstable.glow
    unstable.slack
    unstable.libsForQt5.qtstyleplugins
    unstable.kdePackages.qt6gtk2
    unstable.kdePackages.kate
    unstable.lapce
    unstable.colloid-gtk-theme
    unstable.fabric-installer
    unstable.vscode-fhs
    unstable.obsidian
    unstable.pcscliteWithPolkit
    unstable.dotnetCorePackages.sdk_9_0
    unstable.beeper
    unstable.slack
    unstable.evil-helix
    unstable.zed-editor
    unstable.gdm-settings
    inputs.wezterm.packages.${pkgs.system}.default
    inputs.roc.packages.${pkgs.system}.full
    ];
  
    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };
  
    # List services that you want to enable:
  
    # Enable the OpenSSH daemon.
    services.openssh.enable = true;
  
    # Open ports in the firewall.
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];
    # Or disable the firewall altogether.
    # networking.firewall.enable = false;
  
    services.flatpak.enable = true;
    programs.fish.enable = true;

    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing thisj value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "24.05"; # Did you read the comment?

    
  
    nix.settings.substituters = ["https://wezterm.cachix.org"];
    nix.settings.trusted-public-keys = ["wezterm.cachix.org-1:kAbhjYUC9qvblTE+s7S+kl5XM1zVa4skO+E/1IDWdH0="];
    nix.settings.trusted-users = [ "root" "aidan" ];
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];

    services.pcscd.enable = true;
    
    security.pam.yubico = {
     enable = true;
     debug = false;
     mode = "challenge-response";
     id = [ "12345678" ];
    };

    security.pam.services.gdm.enableGnomeKeyring = true;
    services.gnome.gnome-keyring.enable = true;

    nix.settings.extra-substituters = [
      "https://nix-community.cachix.org"
    ];

    nix.settings.extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];


    nixpkgs.overlays = [
      # GNOME 46: triple-buffering-v4-46
      (final: prev: {
        gnome = prev.gnome.overrideScope (gnomeFinal: gnomePrev: {
          mutter = gnomePrev.mutter.overrideAttrs (old: {
            src = pkgs.fetchFromGitLab  {
              domain = "gitlab.gnome.org";
              owner = "vanvugt";
              repo = "mutter";
              rev = "triple-buffering-v4-46";
              hash = "sha256-C2VfW3ThPEZ37YkX7ejlyumLnWa9oij333d5c4yfZxc=";
            };
          });
        });
      })
  ];
  hardware.graphics.enable32Bit = true;
  hardware.pulseaudio.support32Bit = true;
}
```
