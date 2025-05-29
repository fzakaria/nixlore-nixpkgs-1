From: "interdependence" <interdependence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: add option to load pool credentials into kernel keyring
Date: Thu, 29 May 2025 16:49:24 +0000
Message-ID: <324918.c2919989452@nixpkgs.nixlore.dev>
In-Reply-To: <324918@nixpkgs.nixlore.dev>
References: <324918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324918#issuecomment-2919989452
X-GitHub-Login: interdependence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anyone wanting to use this, I have a working config for both GDM (gnome-keyring) and SDDM (kwallet):

## GDM
```nix
  services.xserver = {
    desktopManager.gnome.enable = true;
    displayManager.gdm.enable = true;
  };

  services.displayManager = {
    autoLogin = {
      enable = true;
      user = "username";
    };
  };

  # Fix for https://github.com/NixOS/nixpkgs/issues/103746
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;

  security.pam.services.gdm-autologin.text = lib.mkForce ''
    auth      requisite     pam_nologin.so
    auth      required      pam_succeed_if.so uid >= 1000 quiet
    auth      optional      ${config.systemd.package}/lib/security/pam_systemd_loadkey.so keyname=zfs-rpool
    auth      optional      ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
    auth      required      pam_permit.so

    account   sufficient    pam_unix.so

    password  requisite     pam_unix.so nullok yescrypt

    session   optional      pam_keyinit.so revoke
    session   include       login
  '';
```

## SDDM
```nix
  services.displayManager = {
    sddm = {
      enable = true;
      wayland.enable = true;
    };
    autoLogin = {
      enable = true;
      user = "username";
    };
  };

  services.desktopManager.plasma6.enable = true;

  systemd.services.display-manager.serviceConfig.KeyringMode = "inherit";

  security.pam.services.sddm-autologin.text = lib.mkForce ''
    auth     requisite pam_nologin.so
    auth     optional  ${config.systemd.package}/lib/security/pam_systemd_loadkey.so keyname=zfs-rpool
    auth     optional  ${pkgs.kdePackages.kwallet-pam}/lib/security/pam_kwallet5.so kwalletd=${pkgs.kdePackages.kwallet}/bin/ksecretd
    auth     required  pam_succeed_if.so uid >= ${toString config.services.displayManager.sddm.autoLogin.minimumUid} quiet
    auth     required  pam_permit.so

    account  include   sddm

    password include   sddm

    session  include   sddm
  '';
```
