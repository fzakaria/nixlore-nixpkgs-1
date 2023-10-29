From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolphin - Menubar setting
Date: Sun, 29 Oct 2023 11:55:28 +0000
Message-ID: <264162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264162
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Tracking another issue, I discovered that the dolphinrc setting for menubar is off: 

![Screenshot_20231029_121443](https://github.com/pjones/plasma-manager/assets/6344099/bd8c087e-bd8c-4135-b796-922a47c78368)

As you see, does it comes without a [category] and sits lonely on top for some reason. 
This breaks rc2nix, as an example. 

When I remove that line, and then trigger the insertion by Dolphin itself (by setting the option there at the GUI) it does insert correctly:

![Screenshot_20231029_124655](https://github.com/NixOS/nixpkgs/assets/6344099/cd2193d0-0baf-437d-9a68-bc1a36280b61)

There seems to be no custom patch, so I am questioning if this is an upstream issue. 
I had not found a report on that, and Garuda does not come with this issue. 



### Steps To Reproduce
Steps to reproduce the behavior:
1. install vanilla NixOS from live media
2. look into /.config/dolphinrc

### Expected behavior
MenuBar=disabled should be located below [MainWindow] 
It is actually located at the first line, without a [Category] tag.

### Notify maintainers

@ttuegel 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.57, NixOS, 23.05 (Stoat), 23.05.4335.898cb2064b6e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264162
