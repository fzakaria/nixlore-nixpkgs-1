From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kmail "Unable to obtain agent type ''."
Date: Fri, 14 Jun 2024 09:01:20 +0000
Message-ID: <319785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319785
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting Kmail I get these errors:

```console
org.kde.pim.akonadicore: Unable to obtain agent type for default resource agent configuration  "/nix/store/09r2b1rhrd6ay2zmdspkk4ysbhivls6m-kdepim-runtime-24.05.0/share/akonadi/firstrun/birthdaycalendar"
org.kde.pim.akonadicore: Unable to obtain agent type for default resource agent configuration  "/nix/store/09r2b1rhrd6ay2zmdspkk4ysbhivls6m-kdepim-runtime-24.05.0/share/akonadi/firstrun/defaultaddressbook"
org.kde.pim.akonadicore: Unable to obtain agent type for default resource agent configuration  "/nix/store/09r2b1rhrd6ay2zmdspkk4ysbhivls6m-kdepim-runtime-24.05.0/share/akonadi/firstrun/defaultcalendar"
org.kde.pim.akonadicore: Unable to obtain agent type for default resource agent configuration  "/nix/store/09r2b1rhrd6ay2zmdspkk4ysbhivls6m-kdepim-runtime-24.05.0/share/akonadi/firstrun/defaultnotebook"
Path override failed for key base::DIR_APP_DICTIONARIES and path '/nix/store/8444gfwrcwgpm50ls2c2vwrjrzfjzh1h-kmail-24.05.0/bin/qtwebengine_dictionaries'
Path override failed for key base::DIR_APP_DICTIONARIES and path '/nix/store/2pjgr8dk8z7m4rrmbiar026g3vyz7m8m-qtwebengine-6.7.1/Path override failed for key base::DIR_APP_DICTIONARIES and path '/nix/store/2pjgr8dk8z7m4rrmbiar026g3vyz7m8m-qtwebengine-6.7.1/libexec/qtwebengine_dictionaries'
libexec/qtwebengine_dictionaries'
org.kde.pim.akonadicore: "Unable to obtain agent type ''."
org.kde.pim.akonadicore: Failed SpecialCollectionsRequestJob::slotResult "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.mailcommon: "The Email program encountered a fatal error and will terminate now.\nThe error was:\nUnable to obtain agent type ''."
org.kde.pim.akonadicore: "Unable to obtain agent type ''."
org.kde.pim.akonadicore: Failed SpecialCollectionsRequestJob::slotResult "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.mailcommon: "The Email program encountered a fatal error and will terminate now.\nThe error was:\nUnable to obtain agent type ''."
org.kde.pim.akonadicore: Failed to request resource "" : "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.akonadicore: "Unable to obtain agent type ''."
org.kde.pim.akonadicore: Failed SpecialCollectionsRequestJob::slotResult "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.mailcommon: "The Email program encountered a fatal error and will terminate now.\nThe error was:\nUnable to obtain agent type ''."
org.kde.pim.akonadicore: Failed to request resource "" : "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.akonadicore: "Unable to obtain agent type ''."
org.kde.pim.akonadicore: Failed SpecialCollectionsRequestJob::slotResult "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.mailcommon: "The Email program encountered a fatal error and will terminate now.\nThe error was:\nUnable to obtain agent type ''."
org.kde.pim.akonadicore: Failed to request resource "" : "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.akonadicore: "Unable to obtain agent type ''."
org.kde.pim.akonadicore: Failed SpecialCollectionsRequestJob::slotResult "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.mailcommon: "The Email program encountered a fatal error and will terminate now.\nThe error was:\nUnable to obtain agent type ''."
org.kde.pim.akonadicore: Failed to request resource "" : "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.akonadicore: "Unable to obtain agent type ''."
org.kde.pim.akonadicore: Failed SpecialCollectionsRequestJob::slotResult "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.mailcommon: "The Email program encountered a fatal error and will terminate now.\nThe error was:\nUnable to obtain agent type ''."
org.kde.pim.akonadicore: Failed to request resource "" : "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"

```
It seems it can't connect to akonadi.


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install kmail on nixos-unstable with:
```nix
pkgs.kdePackages.kmail
pkgs.kdePackages.kmail-account-wizard
pkgs.kdePackages.kmailtransport
pkgs.kdePackages.akonadi
pkgs.kdePackages.kdepim-addons
```
2. Open Kmail


### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/134198062/a85cfb98-4522-42ce-83c6-8b784308e2dc)

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240612.57d6973`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels(ariel): `"nixos-23.11"`
 - nixpkgs: `/nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319785
