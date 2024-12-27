From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KMyMoney: webview broken under Wayland
Date: Fri, 27 Dec 2024 18:20:41 +0000
Message-ID: <347963.c2563931188@nixpkgs.nixlore.dev>
In-Reply-To: <347963@nixpkgs.nixlore.dev>
References: <347963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347963#issuecomment-2563931188
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be Plasma- or NVIDIA-specific? I can't reproduce the problem in GNOME Shell:

![image](https://github.com/user-attachments/assets/b5f6c556-5929-444c-bb06-967cc313acc4)

environment variable | value
---|---
`XDG_SESSION_TYPE` | `wayland`
`XDG_SESSION_DESKTOP` | `gnome`
`XDG_CURRENT_DESKTOP` | `GNOME`
`QT_QPA_PLATFORM` | (not set)

### output of `nix run nixpkgs#nix-info -- -m`

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version:
   ```
   nix-env (Lix, like Nix) 2.91.1
   System type: x86_64-linux
   Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
   Features: gc, signed-caches
   System configuration file: /etc/nix/nix.conf
   User configuration files: /home/das-g/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/das-g/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/das-g/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/das-g/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/das-g/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/n7hy7nx3yka379iln7r9pd09kp4sfjf7-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
   Store directory: /nix/store
   State directory: /nix/var/nix
   Data directory: /nix/store/5gyizzgs7l2r68zwvf0c1x1y5ydixjqj-lix-2.91.1/share
   ```
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`

### output of `nix shell nixpkgs#glxinfo -c glxinfo -B`
```
name of display: :0
display: :0  screen: 0
direct rendering: Yes
Extended renderer info (GLX_MESA_query_renderer):
    Vendor: Intel (0x8086)
    Device: Mesa Intel(R) UHD Graphics 620 (KBL GT2) (0x5917)
    Version: 24.2.6
    Accelerated: yes
    Video memory: 7938MB
    Unified memory: yes
    Preferred profile: core (0x1)
    Max core profile version: 4.6
    Max compat profile version: 4.6
    Max GLES1 profile version: 1.1
    Max GLES[23] profile version: 3.2
OpenGL vendor string: Intel
OpenGL renderer string: Mesa Intel(R) UHD Graphics 620 (KBL GT2)
OpenGL core profile version string: 4.6 (Core Profile) Mesa 24.2.6
OpenGL core profile shading language version string: 4.60
OpenGL core profile context flags: (none)
OpenGL core profile profile mask: core profile

OpenGL version string: 4.6 (Compatibility Profile) Mesa 24.2.6
OpenGL shading language version string: 4.60
OpenGL context flags: (none)
OpenGL profile mask: compatibility profile

OpenGL ES profile version string: OpenGL ES 3.2 Mesa 24.2.6
OpenGL ES profile shading language version string: OpenGL ES GLSL ES 3.20
```
