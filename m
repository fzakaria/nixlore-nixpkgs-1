From: "drxm1" <drxm1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sioyek: no window on wayland
Date: Wed, 25 Feb 2026 14:37:41 +0000
Message-ID: <417301.c3959697865@nixpkgs.nixlore.dev>
In-Reply-To: <417301@nixpkgs.nixlore.dev>
References: <417301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417301#issuecomment-3959697865
X-GitHub-Login: drxm1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `QT_QPA_PLATFORM=xcb` workaround alone is **not sufficient** on NVIDIA+Wayland. Qt6 still defaults to EGL on XCB, which hits the same `3009` (`EGL_BAD_MATCH`) failure. You also need to force GLX:

```
QT_QPA_PLATFORM=xcb QT_XCB_GL_INTEGRATION=xcb_glx sioyek
```

### Debugging: stale socket masking the real error

Sioyek uses a `QLocalServer` socket at `/tmp/sioyek` for single-instance IPC. If a previous sioyek process dies without cleaning up (which happens when the EGL failure leaves it in a broken state), subsequent launches will:

1. Connect to the stale socket
2. Send the file path to the dead instance
3. Exit cleanly with code 0 — **no error output at all**

This makes it look like sioyek silently refuses to start, when the real EGL error is hidden. Fix: `rm -f /tmp/sioyek` before launching.

### Permanent workaround (home-manager / nix wrapper)

```nix
(pkgs.writeShellScriptBin "sioyek" ''
  exec env QT_QPA_PLATFORM=xcb QT_XCB_GL_INTEGRATION=xcb_glx ${pkgs.sioyek}/bin/sioyek "$@"
'')
```

### Environment

- NixOS, Hyprland/Wayland
- NVIDIA GTX 970, driver 580.126.18 (legacy\_580), modesetting enabled
- Qt 6.10.2, sioyek 2.0.0-unstable-2026-02-12
