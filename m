From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Constant Moonraker warnings
Date: Tue, 12 Dec 2023 00:47:11 +0000
Message-ID: <273678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273678
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Moonraker shows warning:
```
Moonraker warnings found.
file_manager: Klipper configuration file not located in 'config' folder.

Klipper Config Path: /etc/klipper.cfg

Config Folder: /var/lib/moonraker/config
```
### Steps To Reproduce
Steps to reproduce the behavior:
```nix
services.moonraker = {
  ## Requires group klipper to access /run/klipper/api socket
  group = "klipper";
  enable = true;
  address = "0.0.0.0";

  # Allows control of system wide reboot, shutdown etc via client API
  allowSystemControl = true;

  settings = {
    server = {
      max_upload_size = 16384;
    };
    octoprint_compat = {
      enable_ufp = true;
      webcam_enabled = true;
    };
    authorization = {
      force_logins = true;
      cors_domains = [
        "http://*.lan"
        "http://*.local"
      ];
      trusted_clients = [
        "10.0.0.0/8"
        "127.0.0.1"
      ];
    };
  };
};

users.groups.klipper = {
  gid = 982;
};
users.users.klipper = {
  uid = 982;
  group = "klipper";
  isSystemUser = true;
};

services.klipper = {
  package = cfg.package;
  enable = true;
  # I think octoprint integration requires the same user
  # as octoprint, thus 'octoprint' by default.
  # Thus, we cannot set it without a conflict if we're using octoprint.
  user = "klipper";
  group = "klipper";
  # DO NOT ENABLE! DOES NOT TRIGGER UPDATES WHEN CHANGE
  # copy config to mutable file path
  # mutableConfig = true;
    firmwares = {
      mcu = {
        enable = true;
        configFile = ./printers/${cfg.printerType}/mcu.env;
      };
    };
};
```
### Expected behavior
No warnings.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/28266167/3419fc6a-505e-4fc1-ad24-a13c22c01365)

### Notify maintainers

@cab404
@vtuan10
@zhaofengli

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20231128.7c4c205`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixPath`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273678
