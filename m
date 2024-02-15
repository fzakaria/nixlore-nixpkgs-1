From: "alecandido" <alecandido@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Prevent Brave browser to request autoupdate
Date: Thu, 15 Feb 2024 11:28:53 +0000
Message-ID: <289020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289020
X-GitHub-Login: alecandido
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Brave browser keeps reporting a failed autoupdate.

![image](https://github.com/NixOS/nixpkgs/assets/10830876/4d7dd906-c6e6-46e7-97d7-dd6e5b2a2f89)

It should be possible to avoid it just adding a CLI option in the `.desktop` entry:
```
Exec=... --disable-features=OutdatedBuildDetector
```
https://github.com/brave/brave-browser/issues/5576

### Steps to reproduce

- install the `brave` package
- open "Brave Web Browser" from the Gnome applications menu
- click the menu button (it is displaying an alert even before clicking) 

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```sh
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11.20231105.15492dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289020
