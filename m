From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Sun, 05 May 2024 15:22:50 +0000
Message-ID: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In TETR.IO, whenever I hover over a setting to see what it does (be it in the config menu, custom game settings, etc.), it'll freeze for a bit, and then WebGL crashes. This happens both with and without TETR.IO PLUS. Additionally, when using PLUS, it will also crash inside its settings if I hover over something with a tooltip. This doesn't happen with [tetrio_flatpak](https://github.com/axtloss/tetrio_flatpak), so I believe this is specific to the Nix package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `tetrio-desktop` (from the unstable repo. Tried with nix-shell, in `configuration.nix` under my user packages, and in my `home.nix`'s `home.packages` using Home Manager, which is how I have it currently installed)
2. Open TETR.IO from command line (`tetrio`), go to config menu for example
3. Hover over an option with the mouse to see what it does

### Expected behavior
I should be able to see what the option changes without any issues.

### Screenshots
(videos)
- Happens with TETR.IO PLUS + on its config window: https://files.catbox.moe/3k4fim.mp4
- Happens on vanilla: https://files.catbox.moe/cxyu3f.mp4
- Does NOT happen with [tetrio_flatpak](https://github.com/axtloss/tetrio_flatpak), still under NixOS: https://files.catbox.moe/yrdl5t.mp4

### Additional context
- When this happens 3 times in one session (by either continuing to play anyway or restarting the game), it will show the black screen. If I continue 2 times, the falling pieces will stop showing (graphical glitch?).
- I don't know if the tooltips have anything to do with the issue, but it seems like it.
- I last updated my packages (with a `sudo nixos-rebuild switch --upgrade-all`) like ~34 hours ago. This was happening before that too.
- `neofetch`'s output in case it helps:
```console
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖            j2@jpc 
          ▜███▙       ▜███▙  ▟███▛            ------ 
           ▜███▙       ▜███▙▟███▛             OS: NixOS 24.05pre619660.63c3a29ca824 (Uakari) x86_64 
            ▜███▙       ▜██████▛              Host: RB Jimny_RBH 
     ▟█████████████████▙ ▜████▛     ▟▙        Kernel: 6.6.29 
    ▟███████████████████▙ ▜███▙    ▟██▙       Uptime: 1 hour, 30 mins 
           ▄▄▄▄▖           ▜███▙  ▟███▛       Packages: 1977 (nix-system), 1508 (nix-user), 50 (flatpak) 
          ▟███▛             ▜██▛ ▟███▛        Shell: bash 5.2.26 (hi i'm editing the output. i use zsh, it sent me to bash because i did a `nix-shell -p neofetch`)
         ▟███▛               ▜▛ ▟███▛         Resolution: 1920x1080 
▟███████████▛                  ▟██████████▙   DE: Plasma 6.0.4 (Wayland) 
▜██████████▛                  ▟███████████▛   WM: kwin 
      ▟███▛ ▟▙               ▟███▛            Icons: breeze-dark [GTK2/3] 
     ▟███▛ ▟██▙             ▟███▛             Terminal: .konsole-wrappe 
    ▟███▛  ▜███▙           ▝▀▀▀▀              CPU: AMD Ryzen 7 6800H with Radeon Graphics (16) @ 4.785GHz 
    ▜██▛    ▜███▙ ▜██████████████████▛        GPU: AMD ATI Radeon 680M 
     ▜▛     ▟████▙ ▜████████████████▛         GPU: NVIDIA Geforce RTX 3070 Ti Laptop GPU 
           ▟██████▙       ▜███▙               Memory: 6127MiB / 31281MiB 
          ▟███▛▜███▙       ▜███▙
         ▟███▛  ▜███▙       ▜███▙                                     
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘                                     

```

### Notify maintainers
- @wackbyte 
- @huantianad 

### Metadata
```console
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.29, NixOS, 24.05 (Uakari), 24.05pre619660.63c3a29ca824`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309293
