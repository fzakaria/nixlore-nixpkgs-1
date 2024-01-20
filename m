From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Logseq crash when copying blocks
Date: Sat, 20 Jan 2024 22:41:56 +0000
Message-ID: <282430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282430
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The GUI hangs when clicking "Copy" in context menu. The window turns blank few seconds after.

Closing the window does not work anymore then. Instead, i get this error in Terminal:
```
Error sending from webFrameMain:  Error: Render frame was disposed before WebFrameMain could be accessed
    at WebFrameMain.send (node:electron/js2c/browser_init:2:93682)
    at WebContents.send (node:electron/js2c/browser_init:2:79161)
    at $electron$window$close_handler$$ (/nix/store/0wrz0hvh8q7kya0hr94jqr54xawamfy6-logseq-0.10.5/share/logseq/resources/app/electron.js:13559:42)
    at BrowserWindow.<anonymous> (/nix/store/0wrz0hvh8q7kya0hr94jqr54xawamfy6-logseq-0.10.5/share/logseq/resources/app/electron.js:16699:20)
    at BrowserWindow.emit (node:events:526:35)
```
Demo: https://www.youtube.com/watch?v=hSdHVRtOZ1E

Similar to https://github.com/NixOS/nixpkgs/issues/264531

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Logseq (in Terminal, to see errors)
2. Select multiple blocks (not text)
3. Right click and select "Copy"

![Screenshot from 2024-01-20 23 10 35](https://github.com/NixOS/nixpkgs/assets/91113/bfbadb42-c2eb-4507-b71a-aa5c444fd5d1)

### Expected behavior
Blocks copied.

### Screenshots
![Screenshot from 2024-01-20 23 01 37](https://github.com/NixOS/nixpkgs/assets/91113/15a71387-c7df-4f0e-adf5-e6a1db812092)

### Additional context

Pantheon desktop (Gtk-based), X11 i think, amdgpu

The [official AppImage](https://logseq.com/downloads) (we extract) works.

`appimage-run Logseq-linux-x64-0.10.5.AppImage`

Get latest version from nixpkgs master:

`nix-shell -p logseq -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz`

This warning comes about 2m 40sec after starting, even when not clicking anything:
```
Warning: vkCreateInstance: Found no drivers!
Warning: vkCreateInstance failed with VK_ERROR_INCOMPATIBLE_DRIVER
    at CheckVkSuccessImpl (../../third_party/dawn/src/dawn/native/vulkan/VulkanError.cpp:88)
    at CreateVkInstance (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:458)
    at Initialize (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:344)
    at Create (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:266)
    at operator() (../../third_party/dawn/src/dawn/native/vulkan/BackendVk.cpp:521)
```
### Notify maintainers

@kilianar (last updates)

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 23.11 (Tapir), 23.11.3019.8bf65f17d807`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282430
