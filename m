From: "Redlonghead" <Redlonghead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/syncthing: Can't declare devices in nixos config unless overrideDevice is false
Date: Sat, 13 Jul 2024 03:50:47 +0000
Message-ID: <326704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326704
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When the option `services.syncthing.overrideDevices` is true you can not use `services.syncthing.settings.devices` to declare devices.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set a device under `services.syncthing.settings.devices`
2. have the option `services.syncthing.overrideDevices = true`
3. rebuild config

### Expected behavior
Judging from the comment on the option I would be able to add the devices in a config permanently and add devices through the UI temporarily but the ones in the config would persist after a reboot.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
My config for syncthing
```nix
services.syncthing = {
  enable = true;
  user = "beacon";
  dataDir = "/home/beacon";
  configDir = "/home/beacon/.config/syncthing/";
  overrideDevices = false;
  overrideFolders = true;

  key = config.sops.secrets."syncthing/CB-FW/key".path;
  cert = config.sops.secrets."syncthing/CB-FW/cert".path;

  settings = {
    devices = { "CB-SNAS-01" = { id = "<ID>"; }; };
    folders = {
      "CB-SRC" = {
        path = "~/src";
        devices = [ "CB-SNAS-01" ];
        ignorePerms = false;
      };
      "CB-Documents" = {
        path = "~/Documents";
        devices = [ "CB-SNAS-01" ];
      };
    };
  };
};
```
### Notify maintainers
@Denperidge @johnhamelink

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.63dacb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/wzx1ba5hqqfa23vfrvqmfmkpj25p37mr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326704
