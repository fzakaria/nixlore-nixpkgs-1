From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-screensaver: Display power management timeouts not triggering with xf86-video-intel Xorg driver by default
Date: Wed, 30 Apr 2025 19:16:04 +0000
Message-ID: <403100.c2843032844@nixpkgs.nixlore.dev>
In-Reply-To: <403100@nixpkgs.nixlore.dev>
References: <403100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403100#issuecomment-2843032844
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can you confirm that when you change the settings the output of `xset q` changes accordingly ?

notably this section:
```
DPMS (Display Power Management Signaling):
  Standby: 660    Suspend: 0    Off: 900
  DPMS is Enabled
  Monitor is On
```

I can't reproduce with a nixos-rebuild-generated vm built on top of 46e634be05ce9dc6d4db8e664515ba10b78151ae


Can you reproduce the issue as follows ?
- create a file vm.nix as follows:
```nix
#vm.nix
{
  config,
  pkgs,
  lib,
  ...
}:
{
  config = {
    services.xserver = {
      enable = true;
      layout = "us";
      xkbVariant = "altgr-intl";
      libinput = {
        enable = true;
        tapping = false;
      };
      xkbOptions = "caps:swapescape, compose:prsc";
      displayManager = {
        lightdm.enable = true;
      };
      desktopManager = {
        xterm.enable = false;
        xfce = {
          enable = true;
        };
      };
    };
    users.users.alice = {
      isNormalUser = true;
      initialPassword = "alice";
      extraGroups = [ "wheel" ];
    };
    users.mutableUsers = false;
  };
}
```
- go to your checkout of 46e634be05ce9dc6d4db8e664515ba10b78151ae
- run `nixos-rebuild build-vm -I nixos-config=$(readlink -f vm.nix) -I nixpkgs=. --fast -j2 && result/bin/run-nixos-vm
- in the vm login as `alice` with password `alice`
- reproduce the issue

My vm is /nix/store/6ijszafc0dp1nj0ha14wkwpkk075h77v-nixos-vm/bin/run-nixos-vm , I expect you should get the same hash.
