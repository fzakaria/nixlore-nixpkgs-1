From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sioyek: no window on wayland
Date: Mon, 16 Jun 2025 18:50:21 +0000
Message-ID: <417301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417301
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Upstream issue: https://github.com/ahrm/sioyek/issues/1283

Sioyek starts but has no window when run under Wayland, showing error messages like

```
QEGLPlatformContext: Failed to create context: 3009
Warning: fallback to QtQuick software backend.
QEGLPlatformContext: Failed to create context: 3009
```

It can work with `QT_QPA_PLATFORM=xcb`.

Not sure if this is related to Nvidia's driver, all users on the upstream issue (and me) are running Nvidia's driver.

May be related to https://bugreports.qt.io/browse/QTBUG-137131. Not sure about this. I tried running their current main branch with Qt5 and it works. Not development cuz that requires Qt6.

### Steps to reproduce

Run sioyek under Wayland, probably on a recent version of Linux with the Nvidia driver.

### Expected behaviour

Show the GUI window

### Screenshots

_No response_

### Relevant log output

```console
QEGLPlatformContext: Failed to create context: 3009
Warning: fallback to QtQuick software backend.
QEGLPlatformContext: Failed to create context: 3009
default_config_path: /nix/store/9qm8ckqa8zkw4pqv37nq5aci27x6np00-sioyek-2.0.0-unstable-2024-09-29/etc/prefs.config
default_keys_path: /nix/store/9qm8ckqa8zkw4pqv37nq5aci27x6np00-sioyek-2.0.0-unstable-2024-09-29/etc/keys.config
...
shader_path: /nix/store/9qm8ckqa8zkw4pqv37nq5aci27x6np00-sioyek-2.0.0-unstable-2024-09-29/share/shaders
SIOYEK
QEGLPlatformContext: Failed to create context: 3009
QRhiGles2: Failed to create temporary context
QEGLPlatformContext: Failed to create context: 3009
QRhiGles2: Failed to create context
Failed to create QRhi for QBackingStoreRhiSupport
QEGLPlatformContext: Failed to create context: 3009
QOpenGLWidget: Failed to create context
QEGLPlatformContext: Failed to create context: 3009
QOpenGLWidget: Failed to create context
warning: found duplicate fz_icc_link in the store
QEGLPlatformContext: Failed to create context: 3009
QOpenGLWidget: Failed to create context
QEGLPlatformContext: Failed to create context: 3009
QOpenGLWidget: Failed to create context
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.92, NixOS, 24.11 (Vicuna), 24.11.20250528.78add7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-22.11, nixpkgs-unstable"`
 - channels(pca006132): `"home-manager, nixpkgs-22.11"`
 - nixpkgs: `/etc/nix/channels/nixpkgs`

### Notify maintainers

@podocarp @stephen-huan @xyven1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417301
