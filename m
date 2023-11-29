From: "n-hass" <n-hass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ModemManager.service does not start automatically by enabling the service
Date: Wed, 29 Nov 2023 04:10:18 +0000
Message-ID: <270809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270809
X-GitHub-Login: n-hass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Given the following configuration, ModemManager.service fails to start on boot.
```
{ config, pkgs, lib, ... }:

{
  environment.systemPackages = with pkgs; [
    vim
    xterm
    raspberrypifw
    usbutils
    ppp
    python311
    gpio-utils
    libgpiod
    networkmanager

    modemmanager
    mobile-broadband-provider-info
    usb-modeswitch
    usb-modeswitch-data
  ];

  time.timeZone = "Australia/Adelaide";

  ### Networking Configuration ###
  networking.hostName = "nixos-dev";
  systemd.services.ModemManager = {
    enable = lib.mkForce true;
  };
  networking.networkmanager = {
    enable = true;

    ensureProfiles.profiles = {
      Cellular = {
        connection = {
          id = "Cellular";
          uuid = "c57dc1eb-5145-4d09-b0cf-281bb039936a";
          type = "gsm";
          interface-name = "cdc-wdm0";
        };
        gsm = {
          apn = "telstra.internet";

          # username and password are not needed for the Telstra network.
          #username = "";
          #password = "";
        };
        ipv4 = {
          method = "auto";
        };
        ipv6 = {
          addr-gen-mode = "default";
          method = "auto";
        };
      };
    };
  };

  services.xserver = {
    enable = false;
    displayManager.gdm.enable = false;
    desktopManager.gnome.enable = false;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "23.11";
}
```
However, a potential workaround exists by specifying ModemManager as being wantedBy `network.target`, as well as its default `multi-user.target`:
```
systemd.services.ModemManager = {
    enable = lib.mkForce true;
    wantedBy = [ "multi-user.target" "network.target" ];
  };
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. List modemmanager as a system package
2. Observe modemmanager.service does not start
3. Observe no change when attempting to force start it by specifying `systemd.services.ModemManager.enable = true` or `lib.mkForce true`

### Expected behavior
ModemManager.service should start automatically if its specified as a system package.

### Notify maintainers

(Had to look through git log, sorry if you are not an active maintainers)
- @amaxine 
- @jtojnar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.2, NixOS, 23.11 (Tapir), 23.11.20231128.31b865a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11-small, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270809
