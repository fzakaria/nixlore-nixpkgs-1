From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gparted: doesn't work on plasma 6 wayland session
Date: Thu, 28 Mar 2024 10:55:02 +0000
Message-ID: <299729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299729
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Launching gparted on Plasma 6 wayland doesn't work

### Steps To Reproduce
Steps to reproduce the behavior:
1. add `pkgs.gparted` to `environment.systemPackages` (in my case I have it in `users.users.myuser.packages`)
2. launch GParted from Plasma 6 Wayland
3. password is promped for elevated privileges. Enter it
4. nothing happens, the window closes

When launching `gparted` from the terminal, this is printed after entering the password:

```
(gpartedbin:7404): Gtk-WARNING **: 11:52:26.506: cannot open display:
```

### Expected behavior
GParted opens (through XWayland I guess)

### Additional context
Other XWayland applications and Wayland applications are both working, through QT and GTK.

### Notify maintainers

The package has no maintainers :( last touched by @r-ryantm so I guess I should notify @ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05pre598085.c75037bbf909`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - channels(fazo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299729
