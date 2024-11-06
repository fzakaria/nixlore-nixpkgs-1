From: "radek-stasta" <radek-stasta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Applications (gnome related possibly) don't work after update
Date: Wed, 06 Nov 2024 10:59:57 +0000
Message-ID: <353990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353990
X-GitHub-Login: radek-stasta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I am using nixos with flakes and Hyprland desktop. After recent update of nixpkgs (unstable), I don't seem to be able to run some applications. So far that happened to me with nautilus and bottles, so maybe there is connection with gnome specific applications. Running those applications with GSK_RENDERER=gl solves the issue, but I didn't have to do that before. Don't know if this is some nixos change or upstream problem (like hyprland).

### Steps To Reproduce
Steps to reproduce the behavior:
1. run nautilus

### Expected behavior
Application opens

### Additional context
```
nautilus
** Message: 11:58:29.302: Connecting to org.freedesktop.Tracker3.Miner.Files
nautilus-application-Message: 11:58:29.302: Failed to initialize display server connection: Cannot invoke method; proxy is for the well-known name org.gnome.Mutter.ServiceChannel without an owner, and proxy was constructed with the G_DBUS_PROXY_FLAGS_DO_NOT_AUTO_START flag
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:763: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:794: FINISHME: support more multi-planar formats with DRM modifiers
Gdk-Message: 11:58:29.893: Error 71 (Protocol error) dispatching to Wayland display.

bottles
11:58:31 (INFO) Launching with URI: None
11:58:31 (INFO) [Activate] request received.
11:58:31 (INFO) Bottles Started!
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:763: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:794: FINISHME: support more multi-planar formats with DRM modifiers
Gdk-Message: 11:58:31.996: Error 71 (Protocol error) dispatching to Wayland display.
```

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 24.11 (Vicuna), 24.11.20241105.4aa3656`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/sh0v21n9zc03b94qjj4jkkg5mbsjkpzr-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353990
