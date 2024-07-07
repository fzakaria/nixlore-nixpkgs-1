From: "jackschu" <jackschu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some displays not recognized anymore after update
Date: Sun, 07 Jul 2024 16:25:11 +0000
Message-ID: <299944.c2212500398@nixpkgs.nixlore.dev>
In-Reply-To: <299944@nixpkgs.nixlore.dev>
References: <299944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299944#issuecomment-2212500398
X-GitHub-Login: jackschu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get an issue where xrandr only picks up a `None-1 connected` after updating from 23.11 to 24.05 where it used to pick up `DP-3 connected primary` and so i get terrible resolution.

trying `hardware.nvidia.modesetting.enable = true;` xrandr does pick up the display seemingly correctly but i get some very weird graphical hiccups (flashing, failing to select, transparency not working)

For now going to stay on 23.11 and see how this shakes out.

---
My info
I'm running with a `NVIDIA GeForce RTX 2070 SUPER` and `AMD Ryzen 5 3600X 6-Core Processor`
with the proprietary drivers

Heres `nix-shell -p nix-info --run "nix-info -m"`
```console
[jackschu@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.2539.49ee0e94463a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
