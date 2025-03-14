From: "pokedart9001" <pokedart9001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sfxr: sdl error on launch
Date: Fri, 14 Mar 2025 04:45:41 +0000
Message-ID: <388849.c2723470986@nixpkgs.nixlore.dev>
In-Reply-To: <388849@nixpkgs.nixlore.dev>
References: <388849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388849#issuecomment-2723470986
X-GitHub-Login: pokedart9001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it turns out even when switching to _stable_ NixOS in my case that the issue persists:
```
➜ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 24.11 (Vicuna), 24.11.20250313.cdd2ef0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/vawkv67jxh8kl4flrqgpcsmn9inqgvjv-source`

➜ nix-shell -p sfxr --command sfxr
[!] sdlkit.h:198  !SDL_Init(0x00000020 | 0x00000010)
```
UPDATE: For my case, after logging into Qtile instead of Hyprland, the games I specified open without issues. Additionally, I had the `SDL_VIDEODRIVER` environment variable set to `wayland`; if I unset that, that resolves the issue with the games as well. Unfortunately, neither of these solutions affect the problem originally listed for `sfxr`. So, I may have only been mistaken about the issue with my games not launching. Apologies for potentially misleading with that.
