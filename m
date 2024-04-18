From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: albert 0.23.0: Could not load any frontend
Date: Thu, 18 Apr 2024 15:29:22 +0000
Message-ID: <305081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305081
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try opening the new version of albert (#303628), it crashes and reports that no frontend plugin is found.

```console
$ albert
10:20:58 [crit:albert] Albert has not been terminated properly. Please check your logs and report an issue.
10:20:58 [warn:albert] Configured frontend plugin 'widgetsboxmodel' does not exist.
10:20:58 [fatal:default] Could not load any frontend.  --  [(null)]
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update albert to 0.23.0
2. Open albert

### Expected behavior
Albert opens normally.

### Additional context
This issue exists under Wayland and X11.

```console
$ albert --report
       Albert version: 0.23.0
           Build date: Jan  1 1980 00:00:00
           Qt version: 6.7.0
            Build ABI: x86_64-little_endian-lp64
   Build architecture: x86_64
     CPU architecture: x86_64
          Kernel type: linux
       Kernel version: 6.8.6-xanmod1
                   OS: NixOS 24.05 (Uakari)
              OS type: nixos
           OS version: 24.05
        Platform name: wayland
           Style name: kvantum
     Available styles: kvantum-dark, kvantum, qt5ct-style, qt6ct-style, Windows, Fusion
           Icon theme: Papirus-Dark
                 Font: Cantarell,11,-1,5,400,0,0,0,0,0,0,0,0,0,0,1
             Language: English
               Locale: en_US
      Binary location: /nix/store/d5zqsjicpw4w2d7z5kky2s9c00p1invr-albert-0.23.0/bin/.albert-wrapped
          Working dir: /home/user/nixpkgs
            Arguments: albert --report
                $LANG: en_US.UTF-8
$QT_QPA_PLATFORMTHEME: qt5ct
                $PATH: /usr/local/bin:/run/wrappers/bin:/home/user/.local/bin:/home/user/.nix-profile/bin:/home/user/.local/state/nix/profile/bin:/home/user/.local/state/nix/profile/bin:/etc/profiles/per-user/user/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin
               $SHELL: /run/current-system/sw/bin/bash
    $XDG_SESSION_TYPE: wayland
 $XDG_CURRENT_DESKTOP: GNOME
     $DESKTOP_SESSION: gnome
 $XDG_SESSION_DESKTOP: gnome
```

#### Logs:
- `QT_LOGGING_RULES='*=true' albert > albert.log`: [albert.log](https://github.com/NixOS/nixpkgs/files/15027049/albert.log)
- `QT_LOGGING_RULES='*=true' albert &> albert_full.log`: [albert_full.log](https://github.com/NixOS/nixpkgs/files/15027055/albert_full.log)
### Notify maintainers

@ericsagnes @synthetica 

Also notifying the author of the last commit @kashw2 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305081
