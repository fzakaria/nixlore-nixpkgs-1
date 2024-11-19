From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Tue, 19 Nov 2024 04:34:28 +0000
Message-ID: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I'm on NixOS, using KDE Plasma 6+KWin under Wayland. After updating the NVIDIA driver and my flake, and doing a rebuild, it gets stuck loading Plasma/KWin, and after a while, `mako` says it's crashed and I'm left with just a mouse cursor on a black screen. I'm not sure what's causing the issue, I'm thinking it's either Plasma 6, its Wayland implementation, or the NVIDIA driver

## Steps To Reproduce

Steps to reproduce the behavior:

1. Use [this NVIDIA/graphics config](https://github.com/JuxGD/nixconfig/blob/main/graphics.nix), [this flake.nix](https://github.com/JuxGD/nixconfig/blob/main/flake.nix) and [this flake.lock](https://github.com/JuxGD/nixconfig/blob/main/flake.lock)
2. Rebuild `sudo nixos-rebuild switch` (I use the `--verbose` flag, but I don't think that matters)
3. Reboot
4. There's a bug!

## Expected behavior

I can use Plasma 6 normally?

## Additional context

- [Here's my NixOS config](https://github.com/JuxGD/nixconfig). In the repo, you can see the time at which I updated [the flake](https://github.com/JuxGD/nixconfig/commit/a8b5eb23fac336224bb14b24fb71c57f6e987a26) and [NVIDIA](https://github.com/JuxGD/nixconfig/commit/ca9630ca6f0d6f09d0845c4d9c302412db006741) (over an hour ago).
- The "Hyprland (systemd service)" and Plasma X11 sessions work just fine (except for the fact that idk how to use hyprland but that's just me)
- As expected, using generations where it worked, still works (thank you NixOS, very cool).
- The generations where the bug started show 25.05 as the version. I imagine this is because I'm on unstable, idk, thought it was worth mentioning
- I'm on a laptop, Acer Nitro 5 (AN-515-46-R69R)
- `neofetch` output (from `nix-shell -p neofetch`):
```
          ▗▄▄▄       ▗▄▄▄▄    ▄▄▄▖            j@jpc 
          ▜███▙       ▜███▙  ▟███▛            ----- 
           ▜███▙       ▜███▙▟███▛             OS: NixOS 25.05.20241115.5e4fbfb (Warbler) x86_64 
            ▜███▙       ▜██████▛              Host: RB Jimny_RBH 
     ▟█████████████████▙ ▜████▛     ▟▙        Kernel: 6.6.61 
    ▟███████████████████▙ ▜███▙    ▟██▙       Uptime: 11 mins 
           ▄▄▄▄▖           ▜███▙  ▟███▛       Packages: 2409 (nix-system), 1889 (nix-user), 25 (flatpak) 
          ▟███▛             ▜██▛ ▟███▛        Shell: bash 5.2.37 
         ▟███▛               ▜▛ ▟███▛         Resolution: 1920x1080 
▟███████████▛                  ▟██████████▙   DE: Plasma 6.2.3 (Wayland) 
▜██████████▛                  ▟███████████▛   WM: kwin 
      ▟███▛ ▟▙               ▟███▛            Icons: breeze-dark [GTK2/3] 
     ▟███▛ ▟██▙             ▟███▛             Terminal: .konsole-wrappe 
    ▟███▛  ▜███▙           ▝▀▀▀▀              CPU: AMD Ryzen 7 6800H with Radeon Graphics (16) @ 4.785GHz 
    ▜██▛    ▜███▙ ▜██████████████████▛        GPU: AMD ATI Radeon 680M 
     ▜▛     ▟████▙ ▜████████████████▛         GPU: NVIDIA Geforce RTX 3070 Ti Laptop GPU 
           ▟██████▙       ▜███▙               Memory: 3475MiB / 31279MiB 
          ▟███▛▜███▙       ▜███▙
         ▟███▛  ▜███▙       ▜███▙                                     
         ▝▀▀▀    ▀▀▀▀▘       ▀▀▀▘                                     
```
- The "Hyprland (systemd service)" session works fine, as does the Plasma X11 one.

## Metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.61, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
- multi-user?: `no`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.10`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

## Notify maintainers

For the NVIDIA driver: @Kiskae (most frequently commited to [the nvidia module](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/hardware/video/nvidia.nix) recently)
For the `plasma-desktop` package: @ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel
For `kdePackages.wayland` (which i'm guessing is relevant): @primeos @codyopel @alyssais 

That's a lot of people, I hope that's not a problem

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357152
