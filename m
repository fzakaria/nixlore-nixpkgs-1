From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vdrift-bin: game does not start
Date: Sun, 21 Jan 2024 17:20:20 +0000
Message-ID: <282647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282647
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`vdrift`, installed with `vdrift-bin` does not start.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install with `nix-shell -p vdrift-bin` on NixOS
2. Start with `vdrift`
3. The game crashes with the following error

```console
INFO: Multi-processor system detected.  Run with -multithreaded argument to enable multithreading (EXPERIMENTAL).
INFO: Starting VDrift: development-full, Revision: , O/S: Unix
INFO: Home directory: /home/yoda
INFO: Settings file: /home/yoda/.vdrift/VDrift.config (does not exist, will be created)
INFO: Data directory: /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data
      DATA_DIR: /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data
INFO: Temporary directory: /home/yoda/.vdrift/tmp
INFO: Log file: /home/yoda/.vdrift/log.txt
ERROR: Failed to load /home/yoda/.vdrift/VDrift.config
INFO: Request OpenGL 3.3 Core Profile context.
INFO: Disabling antialiasing
INFO: Disabling vertical synchronization.
INFO: Video card information:
      GL Vendor: AMD
      GL Renderer: AMD Radeon Graphics (renoir, LLVM 16.0.6, DRM 3.56, 6.7.0)
      GL Version: 4.6 (Core Profile) Mesa 23.1.9
      Texture units: 32
      Maximum texture size: 16384
ERROR: Error loading texture file: /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/textures/weather/cubereflection-nosun.png
ERROR: Couldn't open /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/textures/weather/cubereflection-nosun.png
INFO: Loading /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/shaders/gl3/deferred.conf...
INFO: File /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/shaders/gl3/deferred.conf not found
ERROR: Unable to load GL3 pass information; that's OK, falling back to GL 1 or 2
INFO: Maximum anisotropy: 16
INFO: Maximum color attachments: 8
INFO: Maximum draw buffers (1 required): 8
ERROR: Error loading texture file: /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/textures/weather/cubereflection-nosun.png
ERROR: Couldn't open /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/textures/weather/cubereflection-nosun.png
ERROR: Error loading texture file: /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/textures/weather/cubelighting.png
ERROR: Couldn't open /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/textures/weather/cubelighting.png
ERROR: Unable to open graphics config file: /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/shaders/gl2/deferred.conf
ERROR: EnableShaders: Error loading render configuration file: /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/shaders/gl2/deferred.conf
INFO: Fall back to: basic.conf
ERROR: Unable to open graphics config file: /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/shaders/gl2/basic.conf
ERROR: EnableShaders: Error loading render configuration file: /nix/store/9wymz8q6jsn6c2b98aypq2l72vmp2lhz-vdrift-unstable-2021-09-05/share/games/vdrift/data/shaders/gl2/basic.conf
ERROR: Failed to create renderer.
INFO: Exiting
```

### Expected behavior
The game should start.

### Additional context
I am on GNOME (Wayland).

### Notify maintainers

I hope these are the correct people to notify: @viric @thiagokokada @wegank 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(yoda): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282647
