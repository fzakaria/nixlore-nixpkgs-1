From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing configuration split between config.xml and config.xml.v0
Date: Wed, 06 Dec 2023 05:58:59 +0000
Message-ID: <272410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272410
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My syncthing configuration appears split between two files:
+ `config.xml`: https://pastebin.com/PbjbnVAR
+ `config.xml.v0`: https://pastebin.com/Eef8BPWL

Relevant journalctl logs:
```
Dec 06 00:29:01 desktop p82l405bkkwsbbjigc00iwdd966bs4mx-merge-syncthing-config[1292]: warning: failed to load external entity "/etc/syncthing/config.xml"
Dec 06 00:29:01 desktop syncthing[1285]: [start] 2023/12/06 00:29:01 INFO: syncthing v1.26.1 "Gold Grasshopper" (go1.21.4 linux-amd64) nix@nix 1980-01-01 00:00:00 UTC [noupgrade, stnoupgrade]
Dec 06 00:29:01 desktop syncthing[1285]: [start] 2023/12/06 00:29:01 INFO: Default folder created and/or linked to new config
Dec 06 00:29:01 desktop syncthing[1285]: [start] 2023/12/06 00:29:01 INFO: Default config saved. Edit /etc/syncthing/config.xml to taste (with Syncthing stopped) or use the GUI
Dec 06 00:29:01 desktop syncthing[1285]: [start] 2023/12/06 00:29:01 INFO: Archiving a copy of old config file format at: /etc/syncthing/config.xml.v0
```
My syncthing config:
```
{
  services.syncthing = {
    enable = true;
    dataDir = "/home/will";
    configDir = "/etc/syncthing";
    user = "will";
    openDefaultPorts = true;
    overrideDevices = false; # need this for introducer
    overrideFolders = false; # need this for autoAcceptFolders
    guiAddress = "127.0.0.1:8384";
    settings = {
      options.urAccepted = -1;

      devices.server = {
        id = "V5AV6D5-5ITLYTL-35UHX6S-LKMFZ6U-FVGLEZP-EFGGR3R-O6AVGG7-ONT5MQE";
        autoAcceptFolders = true;
        introducer = true;
      };
    };
  };
  networking.firewall.allowedTCPPorts = [ 8384 ];
}
```
It may be worth mentioning that I have a setup with tmpfs on root, so in theory the config should be wiped every shutdown.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Copy my syncthing nixos config
2. Verify two config files are created, each with about half of what I want them to contain

### Expected behavior
One single config file is generated

### Notify maintainers
@joko @peterhoeg @andrew-d

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 24.05 (Uakari), 24.05.20231203.0c6d8c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
nixpkgs flake lock:
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1701626906,
        "narHash": "sha256-ugr1QyzzwNk505ICE4VMQzonHQ9QS5W33xF2FXzFQ00=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "0c6d8c783336a59f4c59d4a6daed6ab269c4b361",
        "type": "github"
      },
      "original": {
        "id": "nixpkgs",
        "ref": "nixpkgs-unstable",
        "type": "indirect"
      }
    },
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272410
