From: "smyds" <smyds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dolibarr: php version too high
Date: Mon, 22 Apr 2024 11:22:21 +0000
Message-ID: <305977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305977
X-GitHub-Login: smyds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Trying to activate the dolibarr service, in the installation phase, dolibarr complains that the PHP version (8.2.13) is too high, requests version 8.1.0 or lower...

I guess we could add a phpPackage option to change the version of php used ?

### Steps To Reproduce

on nixos 23.11 for a minimal installation add 
```
services.dolibarr = {
  enable = true;
  nginx = {
    rejectSSL = true;
    forceSSL = false;
    enableACME = false;
  };
};
```
to your config, go to `http://localhost/install/check.php` and see the error message about the php version.

### Notify maintainers

@RaitoBezarius

### Metadata

```console
[user@system:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.1209.933d7dc15509`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(smyds): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305977
