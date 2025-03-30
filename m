From: "Ilya-JBR" <Ilya-JBR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.kio-admin: acting as an administrator in dolphin doesn't work anymore
Date: Sun, 30 Mar 2025 06:47:54 +0000
Message-ID: <394540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394540
X-GitHub-Login: Ilya-JBR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When trying to act as administrator in dolphin the following error pops up

Unable to create KIO worker. The KIO worker for protocol “admin” in /nix/store/gjgfsijgsy59gmrb0hgmhwmg33rfqvw4-kio-admin-24.12.3/lib/qt-6/plugins/kf6/kio/admin.so was not loaded because all KIO workers which are located outside of /nix/store/qqcv46w2fyz31zcy4c5gwsxsnhqwvdvq-kio-6.12.0/lib/qt-6/plugins/kf6/kio/ and ask for elevated privileges are considered insecure

### Steps to reproduce

1. open dolphin
2. click on "view" in the menu bar
3. click on "act as administrator"

### Expected behaviour

to be able to act as a administrator and get no errors.

### Screenshots

![Image](https://github.com/user-attachments/assets/74d6cd8d-eb05-4e59-b0fb-858c21f824a2)

### Relevant log output

```console

```

### Additional context

/// collapse-code
``` nix

{ pkgs, ... }:
{
  imports = [
    ./SDDM.nix
  ];
  services = {

    desktopManager.plasma6.enable = true;
    # Enable the KDE Plasma Desktop Environment.
    displayManager = {
      sddm = {
        enable = true;
        wayland.enable = true;
        enableHidpi = true;
        autoNumlock = true;
      };
    };

  };

  systemd = {
    # Global crash handler for drkonqi
    coredump.enable = true;

    user.services.polkit-kde-authentication-agent-1 = {
      description = "polkit-kde-authentication-agent-1";
      wantedBy = [ "graphical-session.target" ];
      wants = [ "graphical-session.target" ];
      after = [ "graphical-session.target" ];
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.kdePackages.polkit-kde-agent-1}/libexec/polkit-kde-authentication-agent-1";
        Restart = "on-failure";
        RestartSec = 1;
        TimeoutStopSec = 10;
      };
    };
  };

  users.users.allen = {
    packages = with pkgs; [
      kdePackages.akregator
      kdePackages.breeze
      kdePackages.breeze-gtk
      kdePackages.libkdcraw
      kdePackages.kcron
      kdePackages.discover
      kdePackages.qtgraphs
      kdePackages.libksysguard
      kdePackages.plasma-vault
      libxcrypt
      cryfs
      kdePackages.qtwebengine
      kdePackages.kservice
      kdePackages.plasma-disks
      kdePackages.baloo-widgets
      kdePackages.dolphin-plugins
      kdePackages.drkonqi
      kdePackages.filelight
      kdePackages.flatpak-kcm
      kdePackages.krecorder
      kdePackages.kcolorchooser
      kdePackages.ksystemlog
      kdePackages.kdesu
      kdePackages.plasma-browser-integration
      kdePackages.kde-cli-tools
      # libsForQt5.kde-cli-tools
      kdePackages.kaccounts-integration
      kdePackages.kaccounts-providers
      kdePackages.kalk
      kdePackages.kpipewire
      kdePackages.kate
      kdePackages.kclock
      kdePackages.kdeconnect-kde
      kdePackages.kdegraphics-thumbnailers
      kdePackages.ffmpegthumbs
      # kdePackages.kamoso
      kdePackages.plasma-welcome
      kdePackages.kolourpaint
      kdePackages.kde-inotify-survey
      kdePackages.kdenetwork-filesharing
      kdePackages.kimageformats
      kdePackages.kio-admin
      kdePackages.kio-extras
      kdePackages.kio-fuse
      kdePackages.kio-gdrive
      kdePackages.kpmcore
      kdePackages.kweather
      # stable.kdePackages.marble
      kdePackages.okular
      kdePackages.kconfig
      texliveFull

      kdePackages.partitionmanager
      # kdePackages.plasma-firewall
      kdePackages.polkit-kde-agent-1
      kdePackages.polkit-qt-1
      kdePackages.sddm-kcm
      kdePackages.plasma-desktop
      # libsForQt5.partitionmanager
      # libsForQt5.polkit-kde-agent
      kdePackages.sonnet
      kdePackages.yakuake
      krename

      kdePackages.xwaylandvideobridge
      aspell
      aspellDicts.en
      aspellDicts.en-computers
      aspellDicts.en-science
      hyphen
      hunspell
      hunspellDicts.en-us
      hunspellDicts.en_US
    ];
  };
}
```
///

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250327.5e5402e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos, stable-24.11"`
 - nixpkgs: `/nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source`


### Notify maintainers
@K900 


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394540
