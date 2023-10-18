From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switching to nixpkgs-unstable breaks keyboard special function shortcut for rfkill
Date: Wed, 18 Oct 2023 18:08:50 +0000
Message-ID: <261880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261880
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hey I noticed when I switch from NixOS 23.05 to the latest unstable nixpkgs version (currently ca012a0), the special function shortcut for rfkill (The XF86RFKill keycode, which is F8 on my Lenovo Yoga 7i 16IRL8) is no longer functions. It functions when I'm on the stable NixOS version 23.05 it works fine, but switching over to the unstable version is what breaks it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install NixOS 23.05 with KDE Plasma
2. Switch the channels from `nixos-23.05` to `nixos-unstable` and update the system to use the packages from the unstable channels
4. Press the key that sends the XF86RFKill keycode (in my case, it's F8)
5. The bug occurs

### Expected behavior
Pressing the key that sends the XF86RFKill keycode should make rfkill run and toggle the wifi and bluetooth card.

### Screenshots
N/A

### Additional context
My system is running KDE Plasma 5.27.8, but this could also be present on other desktop environments

### Notify maintainers
KDE Plasma: @ttuegel @nyanloutre
util-linux: ?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[novaviper@yoganova:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231016.ca012a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/4smdp3v5a9bcg1hpdhl2hs70rq385ykq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261880
