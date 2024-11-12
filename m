From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM fails to launch Plasma wayland session
Date: Tue, 12 Nov 2024 21:55:32 +0000
Message-ID: <355533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355533
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On three different machines, all using SDDM and Plasma, when I try to launch a Plasma wayland session SDDM disappears as if it was launching the selected session, but then it reappears. Under `$HOME/.local/share/sddm/wayland-session.log` I see the following:
```
/nix/store/wyzxp9h0rpj4azidqgsrdfhhd3fi2i9s-sddm-unwrapped-0.21.0/share/sddm/scripts/wayland-session:49: no such file or directory: /nix/store/jvbwa9pj296g0jmcv9cncw6v50992vw1-plasma-workspace-6.2.2/libexec/plasma-dbus-run-session-if-needed /nix/store/jvbwa9pj296g0jmcv9cncw6v50992vw1-plasma-workspace-6.2.2/bin/startplasma-wayland
```
Oddly enough, if I switch to a TTY session and login, I can execute `startplasma-wayland` just fine and checking the paths the all look correct to me
```
vendion on vili ~
➜ ls /nix/store/jvbwa9pj296g0jmcv9cncw6v50992vw1-plasma-workspace-6.2.2/libexec/
baloorunner      kfontprint                         plasma-fallback-session-restore
fontinst         ksmserver-logout-greeter           plasma-fallback-session-save
fontinst_helper  plasma-changeicons                 plasma-sourceenv.sh
fontinst_x11     plasma-dbus-run-session-if-needed

vendion on vili ~ took 0s
➜ ls /nix/store/jvbwa9pj296g0jmcv9cncw6v50992vw1-plasma-workspace-6.2.2/bin
gmenudbusmenuproxy           ksplashqml                   plasma-shutdown
kcminit                      lookandfeeltool              plasma_session
kcminit_startup              plasma-apply-colorscheme     plasma_waitforname
kcolorschemeeditor           plasma-apply-cursortheme     plasmashell
kde-systemd-start-condition  plasma-apply-desktoptheme    plasmawindowed
kfontinst                    plasma-apply-lookandfeel     startplasma-wayland
kfontview                    plasma-apply-wallpaperimage  startplasma-x11
krunner                      plasma-interactiveconsole    xembedsniproxy
ksmserver                    plasma-localegen-helper

vendion on vili ~ took 0s
➜ ls /nix/store/wyzxp9h0rpj4azidqgsrdfhhd3fi2i9s-sddm-unwrapped-0.21.0/share/sddm/scripts/
wayland-session  Xsession
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install KDE Plasma 6 and SDDM with the following
```
  environment.systemPackages = with pkgs; [
    kdePackages.dragon
    #kdePackages.falkon
    kdePackages.filelight
    kdePackages.krdc
    kdePackages.ktimer
    kdePackages.kweather
  ];

  services = {
    desktopManager = {
      plasma6.enable = true;
    };

    avahi = {
      enable = true;
      ipv6 = true;
    };

    geoclue2 = {
      enable = true;
      geoProviderUrl = "https://beacondb.net/v1/geolocate";
      submitData = true;
      submissionUrl = "https://beacondb.net/v2/geosubmit";
    };

    tlp.enable = lib.mkForce false;
  };

  environment.systemPackages = with pkgs; [ wayland waydroid ];

  services = {
    xserver = {
      enable = true;
      xkb = {
        layout = "us";
        variant = "";
        options = "caps:escape";
      };
      excludePackages = [ pkgs.xterm ];
    };
    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
      enableHidpi = true;
    };
    libinput = { touchpad.disableWhileTyping = true; };
  };
```
### Expected behavior
SDDM to launch Plasma wayland session.

### Notify maintainers

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20241105.4aa3656`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355533
