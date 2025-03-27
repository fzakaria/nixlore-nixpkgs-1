From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xdg-desktop-portal-wlr screen recording doesn't work on sway.
Date: Thu, 27 Mar 2025 00:14:15 +0000
Message-ID: <393555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393555
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

Even when enabling xdg.portal.wlr on sway, screen recording does not work in OBS or Chromium. It appears to be choking on the fact that WAYLAND_DISPLAY isn't set, which I believe is a race condition because the variable is set after xdg portal wlr is started.

I have a workaround by running this: 

```
systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP
systemctl --user restart xdg-desktop-portal-wlr xdg-desktop-portal 
```

But I think it should be started by default. 

Here's my nixos config: 

```
{ config, lib, pkgs, ... }:

let
  user = "tombert";
  hostname = "puter";
in {
  system.stateVersion = "24.05";
  time = { timeZone = "America/New_York"; };

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    initrd = {
      availableKernelModules = [
        "nvme"
        "xhci_pci"
        "thunderbolt"
        "usb_storage"
        "usbhid"
        "sd_mod"
        "tpm_tis"
      ];
      luks.devices.main = {
        device = "/dev/disk/by-uuid/56188553-f321-4a80-b4e9-cb6212ab1244";
        allowDiscards = true;
      };
    };
    kernelModules = [
      "v4l2loopback"
      "thunderbolt"
      "atlantic"
      "st"
      "sg"
      "mpt3sas"
      "amdgpu"
      "xpad"
    ];
    extraModulePackages = [ pkgs.linuxPackages_latest.v4l2loopback ];
    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [ "usbcore.autosuspend=-1" ];
  };
  networking = {

    wireless.iwd.enable = true;
    firewall = {
      enable = true;
      allowedUDPPorts = [ 1900 5350 5351 5353 ];
    };
  };

  hardware = {
    #decklink.enable = true;
    xone.enable = true;

    graphics = {
      enable = true;
      enable32Bit = true;
    };
    cpu.amd.updateMicrocode = true;
    enableAllFirmware = true;
  };

  networking = { hostName = hostname; };

  nix.extraOptions = ''
    experimental-features = nix-command flakes
  '';

  powerManagement.powertop.enable = true; # powertop, auto-cpufreq, thermald

  programs = {
    system-config-printer.enable = true;
    zsh.enable = true;
    steam.enable = true;

  };

  users = {
    defaultUserShell = pkgs.zsh;
    #defaultUserShell = pkgs.nushell;

    mutableUsers = false;
    users = {
      "root" = { uid = 0; };
      "${user}" = {
        isNormalUser = true;
        uid = 1001;
        group = "users";
        extraGroups = [
          "audio"
          "docker"
          "i2c"
          "kvm"
          "lp"
          "pipewire"
          "podman"
          "scanner"
          "tss"
          "video"
          "wheel"
        ];
        initialPassword = "pw123";
        openssh.authorizedKeys.keys = [ ];
      };
    };
  };

  xdg.portal = {
      enable = true; 
      wlr.enable = true; 

  }; 
  # xdg = {
  #  autostart.enable = true;
  #  portal = {
  #   enable = true;
  #   config.common.default = "wlr";
  #   extraPortals = [pkgs.xdg-desktop-portal-wlr];
  #   wlr.enable = true;
  #  };
  # };
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraSessionCommands = ''
	    export NIXOS_OZONE_WL=1
	    export XDG_CURRENT_DESKTOP=sway
	    export SDL_VIDEODRIVER=wayland,x11
	    export  QT_WAYLAND_DISABLE_WINDOWDECORATION=1
	    export QT_QPA_PLATFORM=wayland
    '';
  };


  services = {

    xserver.displayManager.gdm.enable = false;
    greetd.enable = false;

    open-webui = {
      enable = false;
      port = 8081;
      environment = {};

    };
    pulseaudio.enable = false;

    hardware = { bolt.enable = true; };

    resolved.enable = true;
    printing = {
      logLevel = "debug";
      stateless = true;
      enable = true;
      drivers = [ pkgs.gutenprint pkgs.splix ];
    };
    consul = {
      enable = true;
      webUi = true;

    };
    avahi = {
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };

    system-config-printer.enable = true;

    gnome.gnome-keyring.enable = true;

    # enable sway window manager
    #xserver = {

    #  enable = true;
    #  displayManager = {
    #    gdm.enable = true;
    #  };
    #  desktopManager.gnome.enable = true;

    #};
    openssh = {
      enable = false;
      openFirewall = true;
      settings = {
        PermitRootLogin = "no";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
      };
      hostKeys = [{
        path = "/persist/ssh/ssh_host_ed25519_key";
        type = "ed25519";
      }];
    };
    pipewire = {
      enable = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
    snapper = {
      configs = {
        home = {
          SUBVOLUME = "/home";
          ALLOW_USERS = [ user ];
          TIMELINE_CREATE = true;
          TIMELINE_CLEANUP = true;
        };
        persist = {
          SUBVOLUME = "/persist";
          ALLOW_USERS = [ user ];
          TIMELINE_CREATE = true;
          TIMELINE_CLEANUP = true;
        };
      };
    };

    thermald = { enable = true; };
  };

  systemd = {

	  services = {
		  iwd.serviceConfig.BindPaths = "/persist/iwd:/var/lib/iwd";
		  nix-daemon.serviceConfig.Environment = "TMPDIR=/swap/build";

	  };
  };

  environment = {
    variables = {
      PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig";
      XCURSOR_SIZE = "96";
      XCURSOR_THEME = "Adwaita";
      XDG_CURRENT_DESKTOP = "sway";
      NIXOS_OZONE_WL = "1";
    };

    systemPackages = with pkgs;
      lib.mkMerge [

        # custom 
        [
          # console stuff
          bat
          parallel
          unzip
          tmux
          openssl
          foot
          dconf-editor
          waybar
          jq
          iw
        ]
        [
          # Development
          neovim
          iwgtk
          evince
          imv
          zsh-fzf-history-search
          galculator
          gcc
          libgcc
          octaveFull
          fzf
          silver-searcher
          gnumake
          clang
          curlFull
          cmake
          jetbrains.idea-community
          graalvm-ce
          #temurin-bin
          #jdk21
          clojure
          gradle
          vscode
          texliveFull
          #okular
          adobe-reader
          nfs-utils
          filezilla
          transmission-remote-gtk
          qemu
          wget
          kdePackages.calligra
        ]

        [
          # Fonts
          comic-mono
          adwaita-icon-theme
        ]

        [
          # math stuff
          tlaplusToolbox
          alloy6
          workcraft
        ]

        [
          # Games
          r2modman
          _86Box-with-roms
          aisleriot
          protonplus
          wine
          winetricks
          itch
          lutris
          heroic
          gamescope
          bigpemu
          mgba
          gdevelop
        ]

        [
          # encryption
          pass
          git
          gnupg
          pinentry
        ]

        [
          # Configuration
          gnome-tweaks
        ]

        [
          # media
          openscad
          vlc
          drawio
          obs-studio
          linuxPackages.v4l2loopback
          v4l-utils
          pavucontrol
          blackmagic-desktop-video
          opentoonz
          lightworks
          bitwig-studio
          krita
        ]

        [
          # communication stuff
          skypeforlinux
          teams-for-linux
          discord
          signal-desktop
          protonvpn-gui
        ]

        [
          # web stuff
          firefox
          google-chrome
          chromium
	  brave
        ]

        [
          # Bureaucratic
          obsidian
          djview
          mutt
          protonmail-bridge
          libreoffice
          onlyoffice-bin
        ]

        [
          # utilities
          wl-clipboard
          gnome-system-monitor
          swaybg
          gnome-calculator
          calc
          ulauncher
          slurp
          cups
          system-config-printer
          virtualbox
          asunder
          makemkv
          rocmPackages.clr
          nautilus
          xfce.thunar
          xdg-desktop-portal
          xfce.tumbler # for thumbnails
          dbus
          gvfs
        ]

        [
          # Tape
          hpe-ltfs
          mt-st
          mtx
          linuxKernel.packages.linux_zen.xone
        ]

        [
          # network
          ethtool
        ]

        [
          # group of programs 3
          fx
          black
        ]
      ];
  };

  zramSwap = {
    enable = true;
    memoryPercent = 20;
    algorithm = "zstd";
  };

  fileSystems = let
    dev = "/dev/mapper/main";
    fsDisk = "btrfs";
    fsTmp = "tmpfs";
    fsBind = "none";
    atime = "noatime";
    comp = "compress-force=zstd:3";
    bindOpts = [ "bind" ];
  in {
    "/" = {
      device = "none";
      fsType = fsTmp;
      options = [ "defaults" "size=16G" "mode=755" ];
    };
    "/boot" = {
      device = "/dev/disk/by-label/boot";
      fsType = "vfat";
    };
    "/persist" = {
      device = dev;
      fsType = fsDisk;
      options = [ "subvol=persist" ];
    };

    "/home" = {
      device = dev;
      fsType = fsDisk;
      options = [ "subvol=home" ];
    };
    "/swap" = {
      device = dev;
      fsType = fsDisk;
      options = [ "subvol=swap" ];
    };
    "/data" = {
      device = dev;
      fsType = fsDisk;
      options = [ "subvol=data" ];
    };
    "/cache" = {
      device = dev;
      fsType = fsDisk;
      options = [ "subvol=cache" ];
    };
    "/nix" = {
      device = dev;
      fsType = fsDisk;
      options = [ "subvol=nix" atime comp ];
    };

    "/etc/nixos" = {
      device = "/persist/nixos";
      fsType = fsBind;
      options = bindOpts;
    };
    "/var/log/journal" = {
      device = "/persist/journal";
      fsType = fsBind;
      options = bindOpts;
    };
    "/root/.cache" = {
      device = "/cache/rootcache";
      fsType = fsBind;
      options = bindOpts;
    };
    "/var/cache" = {
      device = "/cache/varcache";
      fsType = fsBind;
      options = bindOpts;
    };
    "/var/lib/bluetooth" = {
      device = "/persist/bluetooth";
      fsType = fsBind;
      options = bindOpts;
    };
  };

  swapDevices = [{ device = "/swap/swapfile"; }];

  networking.useDHCP = lib.mkDefault true;

  nixpkgs = {
    config = {
      permittedInsecurePackages = [
        "python-2.7.18.8"
        "adobe-reader-9.5.5"
        "electron-27.3.11"
        "libtiff-4.0.3-opentoonz"
      ];
      allowUnfree = true;
    };

    hostPlatform = lib.mkDefault "x86_64-linux";
  };

  #[ { device = "/swap/swapfile"; } ];

}

```


### Steps to reproduce

add `xdg.portal.wlr.enable = true`

Rebuild and reboot.  

Try screen recording in OBS.  The option won't be there. 

Run the commands I mentioned above. 

Restart OBS.  

Screen recording will work. 

### Expected behaviour

xdg-desktop-portal-wlr should start automatically upon boot. 

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250325.698214a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/4m21g6b3bq78vn5skaxjmqwg7fnir87j-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393555
