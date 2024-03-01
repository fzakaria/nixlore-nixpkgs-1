From: "ludrol" <ludrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KdeConnect doesn't work "Library import requires a version"
Date: Fri, 01 Mar 2024 15:47:03 +0000
Message-ID: <292603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292603
X-GitHub-Login: ludrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

KdeConnect doesn't connect and applet gives an error

### Steps To Reproduce
Steps to reproduce the behavior:
1. add to `configuration.nix` `environment.systemPackages = with pkgs; [kdePackages.kdeconnect-kde]`
2. run `sudo nix-channel --add https://nixos.org/channels/nixos-unstable nixos-unstable` and `sudo nix-channel --update`
3. `sudo nixos-rebuild switch --flake /etc/nixos#default`
4. reboot
5. Click on kde applet in bottom dock
6. There is an error popup

### Expected behavior

no error

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

  error message
```
file:///nix/store/bsbh9pqyf7b0xwdz1dvww36js3qkn3fn-kdeconnect-kde-24.02.0/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml: Library import requires a version

file:///nix/store/bsbh9pqyf7b0xwdz1dvww36js3qkn3fn-kdeconnect-kde-24.02.0/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml:8:31: Library import requires a version

file:///nix/store/bsbh9pqyf7b0xwdz1dvww36js3qkn3fn-kdeconnect-kde-24.02.0/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml: Library import requires a version

file:///nix/store/bsbh9pqyf7b0xwdz1dvww36js3qkn3fn-kdeconnect-kde-24.02.0/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml: Library import requires a version

file:///nix/store/bsbh9pqyf7b0xwdz1dvww36js3qkn3fn-kdeconnect-kde-24.02.0/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml: Library import requires a version

file:///nix/store/bsbh9pqyf7b0xwdz1dvww36js3qkn3fn-kdeconnect-kde-24.02.0/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml:12:28: Library import requires a version

file:///nix/store/bsbh9pqyf7b0xwdz1dvww36js3qkn3fn-kdeconnect-kde-24.02.0/share/plasma/plasmoids/org.kde.kdeconnect/contents/ui/main.qml:13:26: Library import requires a version


```
### Notify maintainers

@K900
@ilya-fedin
@LunNova
@mjm
@NickCao
@ttuegel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 24.05 (Uakari), 24.05.20240228.9099616`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/store/cbbsvzjcqvzlylq9s7p6d2gyxh64q88p-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292603
