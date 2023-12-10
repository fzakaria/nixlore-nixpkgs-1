From: "adham-omran" <adham-omran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GIMP Does not render on GNOME after upgrade to 23.11
Date: Sun, 10 Dec 2023 10:36:33 +0000
Message-ID: <273314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273314
X-GitHub-Login: adham-omran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to 23.11 attempting to launch GIMP in GNOME results in the application running as it can be seen in `btop` but it does not render.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open terminal.
2. Type in `gimp` and hit enter.

### Expected behavior
GIMP GUI renders.

### Screenshots
N/A

### Additional context
#### Flake
[My flake, branch `23.11-gnome`](https://codeberg.org/adham/flake/src/branch/23.11-gnome)

#### `gimp` output
```console
[user@system:~]$ gimp
Plug-in "script-fu"
(/nix/store/jfc3qbv9v7vsmvdq35l95qlwirv6418i-gimp-with-plugins-2.10.36/lib/gimp/2.0/plug-ins/script-fu/script-fu) is installing procedure "script-fu-selection-to-anim-image" with a full menu path "<Image>/Filters/Animation/Animators/Selection to AnimImage..." as menu label, this deprecated and will be an error in GIMP 3.0
Plug-in "script-fu"
(/nix/store/jfc3qbv9v7vsmvdq35l95qlwirv6418i-gimp-with-plugins-2.10.36/lib/gimp/2.0/plug-ins/script-fu/script-fu) is installing procedure "script-fu-gap-dup-continue" with a full menu path "<Image>/Video/Duplicate Continue" as menu label, this deprecated and will be an error in GIMP 3.0
Plug-in "script-fu"
(/nix/store/jfc3qbv9v7vsmvdq35l95qlwirv6418i-gimp-with-plugins-2.10.36/lib/gimp/2.0/plug-ins/script-fu/script-fu) is installing procedure "script-fu-anim-lightning" with a full menu path "<Toolbox>/Xtns/Anim/Lightning" as menu label, this deprecated and will be an error in GIMP 3.0
Plug-in "script-fu"
(/nix/store/jfc3qbv9v7vsmvdq35l95qlwirv6418i-gimp-with-plugins-2.10.36/lib/gimp/2.0/plug-ins/script-fu/script-fu) is installing procedure "script-fu-lightning" with a full menu path "<Toolbox>/Xtns/Patterns/Lightning" as menu label, this deprecated and will be an error in GIMP 3.0
```
### Notify maintainers
@jtojnar

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 23.11 (Tapir), 23.11.20231207.b4372c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(adham): `"nixos-unstable"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273314
