From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discover does not work right
Date: Fri, 22 Mar 2024 16:03:05 +0000
Message-ID: <298092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298092
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I want to use Discover as GUI for Flatpak (only, not nix integration needed), but get the following errors:
- RefreshCache not supported by backend
- GetUpdates not supported by backend
I think it has to do with the packagekit backend "test_nop" as set in  https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/misc/packagekit.nix

The flatpaks are listed fine  but the "Fetching updates" page does not work at all.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Discover:
``` nix
...
environment.sytemPackages = with pkgs; [
   kdePackages.discover
   kdePackages.packagekit-qt
];
services.flatpak.enable = true;
xdg.portal.enable = true;
xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
services.packagekit.enable = true; 
....
```
2. start Discover
3. Click errors away
4. Click on "Fetching updates"

### Expected behavior
Available flatpak updates should appear.

### Screenshots
Update page do not work:
![image](https://github.com/NixOS/nixpkgs/assets/43136984/cc625802-d399-4c5a-94af-57b16f11407f)

Other pages work:
![image](https://github.com/NixOS/nixpkgs/assets/43136984/0a0d48b7-128d-4666-9032-e5abde8f34f6)

### Additional context
Maybe related to:
- https://github.com/NixOS/nixpkgs/issues/177946
- https://github.com/NixOS/nixpkgs/issues/178163

### Notify maintainers
@K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240319.b06025f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/zaza7mgggz4m5h6z18kajabf4wciaj47-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298092
