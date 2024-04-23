From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vesktop: no audio sources in "screenshare"
Date: Tue, 23 Apr 2024 20:26:07 +0000
Message-ID: <306374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306374
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Greetings.
As the title says, vesktop  doesn't detect any audio sources when I try to screenshare my browser or game.

Running `vesktop --ozone-platform=x11 &` appear to fix this issue with audio sources.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch vesktop ( wayland native ).
2. Try to screenshare any app.
3. Vesktop will fail to retrieve Audio Sources.

### Expected behavior
Ability to select sound source

### Screenshots

Vesktop wayland native

![image](https://github.com/NixOS/nixpkgs/assets/132572320/e509ef2e-a66d-4b05-a566-05ac0cc98401)

Vesktop xwayland

![image](https://github.com/NixOS/nixpkgs/assets/132572320/0389d3b5-3735-4ee2-ae43-153585cbf45b)

### Additional context

Console output Wayland native
```shell
(electron:143375): Gtk-WARNING **: 23:04:49.138: Theme parsing error: gtk.css:7763:16: 'border-spacing' is not a valid property name
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.

(electron:143375): Gtk-WARNING **: 23:04:49.340: Theme parsing error: gtk.css:7763:16: 'border-spacing' is not a valid property name
[arRPC > ipc] not available, trying again (attempt 1)
[arRPC > ipc] listening at /run/user/1000/discord-ipc-1
[arRPC > websocket] 6463 in use!
[arRPC > websocket] listening on 6464
[arRPC > process] started
Error occurred in handler for 'VencordGetUpdates': Error: No handler registered for 'VencordGetUpdates'
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:78494)
    at WebContents.emit (node:events:514:28)
'loop->recurse > 0' failed at ../src/pipewire/thread-loop.c:426 pw_thread_loop_wait()
Failed to initialise venmic. Make sure you're using pipewire Error: libstdc++.so.6: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2214)
    at Module._extensions..node (node:internal/modules/cjs/loader:1343:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2441)
    at Module.load (node:internal/modules/cjs/loader:1098:32)
    at Module._load (node:internal/modules/cjs/loader:945:12)
    at c._load (node:electron/js2c/node_init:2:13672)
    at Module.require (node:internal/modules/cjs/loader:1122:19)
    at require (node:internal/modules/helpers:130:18)
    at Ga (VCDMain:31:4867)
    at VCDMain:31:5259 {
  code: 'ERR_DLOPEN_FAILED'
}
```Console output xWayland
```shell
(electron:152323): Gtk-WARNING **: 23:18:33.212: Theme parsing error: gtk.css:7763:16: 'border-spacing' is not a valid property name
DRM kernel driver 'nvidia-drm' in use. NVK requires nouveau.

(electron:152323): Gtk-WARNING **: 23:18:33.461: Theme parsing error: gtk.css:7763:16: 'border-spacing' is not a valid property name
[arRPC > ipc] not available, trying again (attempt 1)
[arRPC > ipc] listening at /run/user/1000/discord-ipc-1
[arRPC > websocket] 6463 in use!
[arRPC > websocket] listening on 6464
[arRPC > process] started
src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

src/gbm_drv_common.c:130: GBM-DRV error (get_bytes_per_component): Unknown or not supported format: 808530000

Error occurred in handler for 'VencordGetUpdates': Error: No handler registered for 'VencordGetUpdates'
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:78494)
    at WebContents.emit (node:events:514:28)
[2024-04-23 23:18:46.271] [venmic] [info] [patchbay] (get) running venmic 3.3.2
[2024-04-23 23:18:46.288] [venmic] [info] [patchbay] (add_global) found metadata: 39
```### Notify maintainers

@getchoo
@Scrumplex
@vgskye
@pluiedev

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240421.6143fc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix Super) 2.22.0pre20240405_afffb66`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/cc0ribc27c349w1v2anrby7z8kigy5pq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306374
