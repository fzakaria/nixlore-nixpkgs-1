From: "frikisama" <frikisama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam: Ability to enable systemd_loadkey
Date: Wed, 12 Aug 2026 08:17:21 +0000
Message-ID: <417965.c5264164324@nixpkgs.nixlore.dev>
In-Reply-To: <417965@nixpkgs.nixlore.dev>
References: <417965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417965#issuecomment-5264164324
X-GitHub-Login: frikisama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is looking for a solution for gdm, here is an extract from my (finally) working (again...) config:

```
 security.pam.services.gdm-autologin = {
    rules.auth = {
      gdm = {
        enable = lib.mkForce false;
      };
      systemd-loadkey = {
        order = config.security.pam.services.gdm-autologin.rules.auth.gnome_keyring.order - 100;
        control = "optional";
        modulePath = "${pkgs.systemd}/lib/security/pam_systemd_loadkey.so";
      };
    };
  };
  systemd.services.display-manager.serviceConfig.KeyringMode = lib.mkForce "inherit";
```

In case you are wondering, the mkForce statements are necessary because gdm.nix from nixpkgs already sets these options and they need to be forced, currently at least.
