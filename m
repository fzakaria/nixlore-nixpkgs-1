From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vintage story fails to capture mouse on wayland
Date: Mon, 06 Nov 2023 08:44:19 +0000
Message-ID: <265817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265817
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the game Vintage Story can't capture the mouse, causing it to be unplayable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use a sway or hyprland session
2. run vintagestory from the vintagestory package
3. enter a game and move the camera around - this step requires having a copy of the game as it is paid proprietary software

### Expected behavior
The camera moves around correctly like any other first person game. Instead, due to the bug, the mouse stays visible on the screen and the camera jerks around.

### Additional context
I thought this was an upstream bug, but then I noticed the game is running as an xwayland client even though the developers says it supports wayland. It seems the game has SDL2 has a dependency on nixpkgs so it might be using SDL. I tried setting `SDL_VIDEODRIVER=wayland` but it still runs as an XWayland client.

It might also be a wlroots bug. The bug has been seen on hyprland and sway, so it is unlikely to be a bug in both WMs (or maybe I am wrong).

Maybe something is wrong in the packaging, and running it as a native wayland client would fix the issue.

The bug was reported upstream by @neirenoir here: https://github.com/anegostudios/VintageStory-Issues/issues/3152

### Notify maintainers

@GiggleSquid @Artturin 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.11 (Tapir), 23.11pre544052.85f1ba3e5167`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"home-manager, nixos"`
 - channels(fazo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265817
