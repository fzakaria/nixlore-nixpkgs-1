From: "Joseph-DiGiovanni" <Joseph-DiGiovanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: autologin unlocks keyring when possible
Date: Tue, 23 Jul 2024 10:28:28 +0000
Message-ID: <282317.c2244840559@nixpkgs.nixlore.dev>
In-Reply-To: <282317@nixpkgs.nixlore.dev>
References: <282317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282317#issuecomment-2244840559
X-GitHub-Login: Joseph-DiGiovanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what does your nix configuration look like to test this?

@DocBrown101 I just imported this into my existing 24.05 config:

```
{ config, lib, pkgs, ... }:

{
  # Auto login will attempt to unlock gnome keyring using LUKS passphrase.
  # See https://github.com/NixOS/nixpkgs/pull/282317
 
  boot.initrd.systemd.enable = lib.mkForce true;

  security.pam.services.gdm-autologin.text = lib.mkForce ''
    auth      requisite     pam_nologin.so
    auth      required      pam_succeed_if.so uid >= 1000 quiet
    ${lib.optionalString config.security.pam.services.login.enableGnomeKeyring ''
      auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
      auth       optional                    ${pkgs.gnome.gnome-keyring}/lib/security/pam_gnome_keyring.so
    ''}
    auth      required      pam_permit.so

    account   sufficient    pam_unix.so

    password  requisite     pam_unix.so nullok yescrypt

    session   optional      pam_keyinit.so revoke
    session   include       login
  '';
}
```

EDIT: Updated for clarity and to reflect changes in PR
