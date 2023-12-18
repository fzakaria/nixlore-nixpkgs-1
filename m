From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud28: ResourceLocator can not find a web root
Date: Mon, 18 Dec 2023 23:27:54 +0000
Message-ID: <275293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275293
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating Nextcloud from 27.1.4.1 to 28.0.0 the following error is logged every time the user visits a page with an app active
(replace `<app>` with app name):
```
Dec 19 00:04:04 unimatrix-01 Nextcloud[1454]: {"reqId":"LNlHwbYYPcck5uKsN1Lh","level":3,"time":"2023-12-18T23:04:04+00:00","remoteAddr":"141.30.226.119","user":"generic","app":"lib","method":"GET","url":"/apps/files/","message":"ResourceLocator can not find a web root (root: /var/lib/nextcloud, file: apps/<app>/l10n/de.js, webRoot: , throw: false)","userAgent":"Mozilla/5.0 (X11; Linux x86_64; rv:120.0) Gecko/20100101 Firefox/120.0","version":"28.0.0.11","data":{"app":"lib"}}
```
It only seems to happen with l10n js files and the request still completes successfully.
Furthermore, the instance seems to be still operational.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a Nextcloud 28 instance
2. Visit any page with an app active
3. Check the journal

### Expected behavior
No error should be logged.

### Additional context
[NixOS configuration](https://github.com/Deric-W/home_network/blob/003009e0625dc5ce262733b30cb1cdaeebe0d3f6/hosts/unimatrix-01/flake.nix)
Lockfile:
```
{
  "nodes": {
    "generic": {
      "locked": {
        "lastModified": 1,
        "narHash": "sha256-Rg45l1FAI1/1SVhx7z7RSAbLmu0PvOPup/9VyeHkOXc=",
        "path": "/nix/store/n062zsiwmdhj07661xi4l28ksqw1wfri-source/users/Generic",
        "type": "path"
      },
      "original": {
        "path": "/nix/store/n062zsiwmdhj07661xi4l28ksqw1wfri-source/users/Generic",
        "type": "path"
      }
    },
    "nixos-hardware": {
      "locked": {
        "lastModified": 1702453208,
        "narHash": "sha256-0wRi9SposfE2wHqjuKt8WO2izKB/ASDOV91URunIqgo=",
        "owner": "NixOS",
        "repo": "nixos-hardware",
        "rev": "7763c6fd1f299cb9361ff2abf755ed9619ef01d6",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "master",
        "repo": "nixos-hardware",
        "type": "github"
      }
    },
    "nixpkgs": {
      "locked": {
        "lastModified": 1702780907,
        "narHash": "sha256-blbrBBXjjZt6OKTcYX1jpe9SRof2P9ZYWPzq22tzXAA=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "1e2e384c5b7c50dbf8e9c441a9e58d85f408b01f",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-23.11",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs-stable": {
      "locked": {
        "lastModified": 1702777222,
        "narHash": "sha256-/SYmqgxTYzqZnQEfbOCHCN4GzqB9uAIsR9IWLzo0/8I=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "a19a71d1ee93226fd71984359552affbc1cd3dc3",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "release-23.05",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "generic": "generic",
        "nixos-hardware": "nixos-hardware",
        "nixpkgs": "nixpkgs",
        "sops-nix": "sops-nix"
      }
    },
    "sops-nix": {
      "inputs": {
        "nixpkgs": [
          "nixpkgs"
        ],
        "nixpkgs-stable": "nixpkgs-stable"
      },
      "locked": {
        "lastModified": 1702937567,
        "narHash": "sha256-bUNl3GPqRgTGp13+oV1DrYa1/NHuGHo5SKmr+RqC/2g=",
        "owner": "Mic92",
        "repo": "sops-nix",
        "rev": "f7db64b88dabc95e4f7bee20455f418e7ab805d4",
        "type": "github"
      },
      "original": {
        "owner": "Mic92",
        "repo": "sops-nix",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
### Notify maintainers

@schneefux
@bachp
@globin
@Ma27

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.11 (Tapir), 23.11.20231217.1e2e384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-22.11, nixos-hardware, nixpkgs-22.11, sops-nix"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275293
