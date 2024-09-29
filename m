From: "vendion" <vendion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM: Can't login into plasma wayland sessions / sddm-helper exited with 1
Date: Sun, 29 Sep 2024 15:55:06 +0000
Message-ID: <287646.c2381407382@nixpkgs.nixlore.dev>
In-Reply-To: <287646@nixpkgs.nixlore.dev>
References: <287646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287646#issuecomment-2381407382
X-GitHub-Login: vendion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be a seperate issue, but when I try to login to a Plasma Wayland session with SDDM it seems as though the SDDM process just restarts (as in the default TTY session from the system boot flashes then SDDM starts up again). Launching an X11 session works just fine, and if I switch to a TTY (example TTY2) and login I can launch a Plasma Wayland session just fine with the `startplasma-wayland` command just fine.

### Steps to reproduce:

I have the following options set in my flake

Relavent snippet of https://git.sr.ht/~vendion/vendionOS/tree/master/item/hosts/common/optional/services/sddm.nix
```nix
services = {
    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
      enableHidpi = true;
  };
}
```
Relavent snippet of https://git.sr.ht/~vendion/vendionOS/tree/master/item/hosts/common/optional/kde.nix
```nix
services = {
    desktopManager = {
      plasma6.enable = true;
    };
  };
```

### Extra context:

```
cat .local/share/sddm/wayland-session.log
/nix/store/shlcpqycfm5ni30aigipjfig8lxg112w-sddm-unwrapped-0.21.0/share/sddm/scripts/wayland-session:49: no such file or directory: /nix/store/1c1580lym6lyjyrc8hidmdrp21zzxwp8-plasma-workspace-6.1.5/libexec/plasma-dbus-run-session-if-needed /nix/store/1c1580lym6lyjyrc8hidmdrp21zzxwp8-plasma-workspace-6.1.5/bin/startplasma-wayland
```
```
vendion on vili ~
➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.10-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20240926.1925c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - nixpkgs: `/nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source`
 ```
