From: "ImBearChild" <ImBearChild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt: Newly introduced QML import mechanism breaks KDE application
Date: Tue, 30 Jan 2024 04:36:42 +0000
Message-ID: <284912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284912
X-GitHub-Login: ImBearChild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Versioned QML import paths introduced in #281486 will lead to broken kde applications.

Issues include visual glitches, disabled mouse scroll, and potentially other functional problems. A temporary workaround exists, but a proper fix is needed.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Upgrade your nixpkgs to leatest version.
2. Run a KDE application that uses Kirigami (e.g., KDE Systemsettings).
4. Observe broken behavior (visual glitches, scroll issues).
5. Run with `QML2_IMPORT_PATH=$NIXPKGS_QT5_QML_IMPORT_PATH`. (this partly undoes #281486 changes)
7. Observe expected behavior.

### Expected behavior

KDE applications run normally without any visual or functional issues.

### Screenshots

Start application normally:

![image](https://github.com/NixOS/nixpkgs/assets/29907700/e0d8d208-74e5-43dd-807d-e5c22bf2e3b6)
![image](https://github.com/NixOS/nixpkgs/assets/29907700/ad42cb29-e9cd-4e05-b610-434b56d37ea2)

Start application with `QML2_IMPORT_PATH=$NIXPKGS_QT5_QML_IMPORT_PATH`:

![image](https://github.com/NixOS/nixpkgs/assets/29907700/f7d33ec2-9a71-451a-b479-5f08aa24335f)

### Additional context

Qt related configuration of my system:
```nix
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
  qt.enable = true;
  qt.platformTheme = "kde";
  environment.systemPackages = with pkgs; [
    libsForQt5.plasma-integration
    libsForQt5.qtstyleplugin-kvantum
    qt6Packages.qtstyleplugin-kvantum
  ];
```
Although Kvantum is installed, disable it won't fix this issue. Same problem also occurs under breeze theme.

### Notify maintainers

@NickCao @K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.75, NixOS, 24.05 (Uakari), 24.05.20240127.c002c6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gsydlhd8sya1wf5prv1p8sg4dd91gna4-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284912
