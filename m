From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Tue, 27 Jan 2026 23:25:43 +0000
Message-ID: <281710.c3808091651@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-3808091651
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm running NixOS unstable and using the Devedition for Firefox.
Plasma-Browser-Integration works fine for me.

Desktop Related Nix-Config
```Nix
{
  services = {
    desktopManager.plasma6.enable = true;

    displayManager = {
      sddm = {
        enable = true;
        wayland.enable = true;
      };
      defaultSession = "plasma";
    };

    kmscon = {
      enable = true;
      extraConfig = "font-size=16";
      extraOptions = "--term xterm-256color";
      fonts = with pkgs; [
        {
          name = "FiraCode Nerd Font Mono";
          package = nerd-fonts.fira-code;
        }
      ];
      hwRender = true;
      useXkbConfig = true;
    };
  };

  environment = {
    shells = with pkgs; [ zsh ];

    plasma6.excludePackages = with pkgs.kdePackages; [
      elisa
    ];

    sessionVariables = {
      # Wayland for Chrome and Electron Apps
      #NIXOS_OZONE_WL = "1";
      PINENTRY_KDE_USE_WALLET = 1;
    };
  };

  xdg.portal = {
    enable = true;
    # use portals for xdg-open within FHS environments
    # https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-2057678779
    xdgOpenUsePortal = true;
    #wlr.enable = true;
    extraPortals = with pkgs; [
      #xdg-desktop-portal-wlr
      kdePackages.xdg-desktop-portal-kde
      # Without gtk-portal or alternatively gnome.adwaita-icon-theme package (probably arc-theme too)
      # the cursor shown by firefox is too small (themes only fix size, gtk-portal uses KDE cursor).
      xdg-desktop-portal-gtk
    ];
  };

  programs = {
    chromium = {
      enable = true;
      enablePlasmaBrowserIntegration = true;
    };

    # dconf for virt-manager and GTK themes in wayland
    dconf.enable = true;

    firefox = {
      enable = true;
      package = pkgs.firefox-devedition;
      nativeMessagingHosts.packages = with pkgs; [
        ff2mpv
      ];
    };

    zsh.enable = true;
  };

  environment.systemPackages = with pkgs; [
    brave
    google-chrome
    kdePackages.discover
    kdePackages.filelight
    kdePackages.kate
    kdePackages.kcalc
    # Widgets like "Application Title Bar" need kreadconfig6, kwriteconfig6
    kdePackages.kconfig
    kdePackages.kdenlive
    kdePackages.kleopatra
    kdePackages.qtimageformats
    kdePackages.qtstyleplugin-kvantum
    kdePackages.skanlite
    kdePackages.yakuake
    kdotool
    mpv
    qpwgraph
    qt6.qtimageformats
    stdenv.cc
    vivaldi
    zsh-fzf-tab
    zsh-syntax-highlighting
    zsh-z
  ];

  nixpkgs = {
    config = {
      allowBroken = false;
      allowUnfree = true;
      cudaSupport = true;
    };
  };
}
```
These are my desktop-related options, a few more than necessary, but perhaps they will help you solve your problem.
- Installation in `environment.systemPackages` should not be necessary and will most likely not trigger the integration.
- The Firefox integration may require the options for `xdg.portal`, but that's just a guess.
- Enabling the `chromium` policies even allows the Plasma Integration Add-on to be used not only in Chrome but also in Brave and Vivaldi and probably even more chromium based browsers.

Nix-Info
```SH
$> nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260116.e4bae1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/kfcxqcxb9hcq6x33sg4cmwakbb1ifwg9-source`
```
