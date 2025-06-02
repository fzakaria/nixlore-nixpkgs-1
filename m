From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: code-cursor: cannot run with wayland
Date: Mon, 02 Jun 2025 04:55:36 +0000
Message-ID: <413129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413129
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I can't run cursor without x11.
on my device vesktop, youtube-music or many apps work with wayland but not this package.

I didn't have this problem until a while ago.
because this package worked with x11.

my other packages work fine with wayland (I think)

### Steps to reproduce

https://github.com/Sly-Harvey/NixOS/blob/master/modules/hardware/video/nvidia.nix

I use these flake files.
you can see what I generally use on this repo

### Expected behaviour

I'm not sure if it's me, but I didn't have any problems until a while ago. I don't see such a problem even though wayland is used in other applications in the system

https://github.com/NixOS/nixpkgs/pull/406148
https://github.com/NixOS/nixpkgs/pull/401864


### Screenshots

https://github.com/user-attachments/assets/66554e63-0f40-42ac-8434-50d918d32aba

### Relevant log output

```console
~ ❯ cursor

(cursor:41171): Gtk-WARNING **: 07:40:44.942: Unknown key Settings in /home/zynix/.config/gtk-3.0/settings.ini
[41171:0602/074044.972490:ERROR:object_proxy.cc(576)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[41171:0602/074044.972500:ERROR:select_file_dialog_linux_portal.cc(308)] Failed to read portal version property
Warning: 'update' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-wayland-ime' is not in the list of known options, but still passed to Electron/Chromium.
[main 2025-06-02T04:40:45.050Z] updateURL https://api2.cursor.sh/updates/api/update/linux-x64/cursor/0.50.5/49eea0ff0b8ee18b5b88bbe2da7dd04d0e735894b3fdb96d1ee1da2f1f06a396/stable
[main 2025-06-02T04:40:45.050Z] update#setState idle
Error: Cannot find module './build/Debug/keymapping'
Require stack:
- /nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1232:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:124485)
    at Module._load (node:internal/modules/cjs/loader:1058:27)
    at c._load (node:electron/js2c/node_init:2:16955)
    at Module.require (node:internal/modules/cjs/loader:1318:19)
    at require (node:internal/modules/helpers:179:18)
    at NativeBinding._init (/nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:19:24)
    at NativeBinding.getKeyMap (/nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:24:10)
    at exports.getKeyMap (/nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:63:18)
    at W2 (file:///nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/out/main.js:53:29678)
    at jh.g (file:///nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/out/main.js:53:30195) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js'
  ]
}
TypeError: Cannot read properties of null (reading 'getCurrentKeyboardLayout')
    at NativeBinding.getCurrentKeyboardLayout (/nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:34:29)
    at exports.getCurrentKeyboardLayout (/nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:60:18)
    at W2 (file:///nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/out/main.js:53:29694)
    at jh.g (file:///nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/out/main.js:53:30195)
TypeError: Cannot read properties of null (reading 'onDidChangeKeyboardLayout')
    at NativeBinding.onDidChangeKeyboardLayout (/nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:43:22)
    at exports.onDidChangeKeyboardLayout (/nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/node_modules/native-keymap/index.js:66:18)
    at jh.g (file:///nix/store/rl94syzwgdwi54wp66gpx4hywcsxrkyb-cursor-0.50.5-extracted/usr/share/cursor/resources/app/out/main.js:53:30207)
libEGL warning: egl: failed to create dri2 screen
[main 2025-06-02T04:40:46.403Z] Extension host with pid 41374 exited with code: 0, signal: unknown.
[main 2025-06-02T04:40:46.413Z] [UtilityProcess id: 1, type: fileWatcher, pid: 41373]: crashed with code 15 and reason 'killed'
[41171:0602/074046.482142:ERROR:wayland_event_watcher.cc(47)] libwayland: warning: queue 0xfa400a58d40 destroyed while proxies still attached:

[41171:0602/074046.482189:ERROR:wayland_event_watcher.cc(47)] libwayland:   wl_shm_pool#50 still attached
```

### Additional context

Hyprland , 7950X iGPU disabled(BIOS) , Nvidia RTX 4070 SUPER

I have tried different kernel or driver solutions.
No matter what I tried, I could not find a solution.
The only way seems to be to run it with x11.

If there is anything you want me to check or do, I will do it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.0, NixOS, 25.11 (Xantusia), 25.11.20250601.0d0bc64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/nfhd4av80pvzyikkpym3x1x2gk304fym-source`

### Notify maintainers

@aspauldingcode 
@Prince213 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413129
