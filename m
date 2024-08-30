From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvirtd service starts every rebuild
Date: Fri, 30 Aug 2024 03:48:20 +0000
Message-ID: <338314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338314
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
As described in the title, the libvirtd service is started on every rebuild. Ideally, it would only starts on relevant changes to its config. 
My rebuild output after making no external changes: 

```
~ ❯ sudo nixos-rebuild switch
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for emanresu...
restarting sysinit-reactivation.target
the following new units were started: libvirtd.service
```

### Steps to reproduce

Set `virtualisation.libvirtd.enable = true;`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.05 (Uakari), 24.05.20240827.36bae45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.4`
 - nixpkgs: `/nix/store/6x9871n5b2whrrf51gfciszvink2avm0-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338314
