From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Split extension app out of gnome.gnome-shell
Date: Thu, 21 Mar 2024 21:55:21 +0000
Message-ID: <297847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297847
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gnome.gnome-shell-extensions can't be removed

### Steps To Reproduce
Steps to reproduce the behavior:
1. Exclude package 
2. Rebuild
3. Reboot
4. Package still exists
![image](https://github.com/NixOS/nixpkgs/assets/23100970/f339230f-5582-4326-ba19-0c91f28575d1)


### Expected behavior
gnome.gnome-shell-extensions should be removed

https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/x11/desktop-managers/gnome.nix#L451
https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/x11/desktop-managers/gnome.nix#L381

### Additional context
In situation when package can't be removed because is required by gnome-shell maybe it will be better replace `gnome.gnome-shell-extensions` by `gnome-extension-manager` in new gnome release of NixOS? As is the case with openSuSe MicroOS and Fedora Silverblue spins ( Universal Blue ).

### Notify maintainers
@jtojnar 
@amaxine 
@dasj19
@hedning
@bobby285271

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
[kamilcynk@nixos:~]$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre598982.b06025f1533a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297847
