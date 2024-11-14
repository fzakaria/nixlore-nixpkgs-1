From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recent QGIS can only be run as root on non-NixOS
Date: Thu, 14 Nov 2024 21:01:32 +0000
Message-ID: <356000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356000
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

A colleague is running into trouble with recent nixpkgs-unstable versions of QGIS on Ubuntu 24.04.1:

-  The 2024-01-25 version runs fine: `nix-shell --include nixpkgs=https://github.com/NixOS/nixpkgs/archive/7a339d87931bba829f68e94621536cad9132971a.tar.gz --packages qgis --run qgis`
- The 2024-02-24 and more recent versions like 2024-11-15 crash:
   ```
   ❯ nix-shell --include nixpkgs=https://github.com/NixOS/nixpkgs/archive/336eda0d07dc5e2be1f923990ad9fdb6bc8e28e3.tar.gz --packages qgis --run qgis
   (process:2073785): Gtk-WARNING **: 10:13:24.114: Locale not supported by C library.
   	Using the fallback 'C' locale.
   Gtk-Message: 10:13:24.159: Failed to load module "canberra-gtk-module"
   Gtk-Message: 10:13:24.159: Failed to load module "canberra-gtk-module"
   Warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 4.3, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize 0, samples 1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::CompatibilityProfile)
   Warning: qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 4.3, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize 0, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize 0, samples 1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::CompatibilityProfile)
   Fatal: Could not initialize GLX
   QGIS died on signal -1Could not attach to process.  If your uid matches the uid of the target
   process, check the setting of /proc/sys/kernel/yama/ptrace_scope, or try
   again as the root user.  For more details, see /etc/sysctl.d/10-ptrace.conf
   ptrace: Operation not permitted.
   No thread selected
   No stack.
   gdb returned 256
   /tmp/nix-shell-2062658-0/rc: line 3: 2073785 Aborted                 (core dumped) qgis
   ```
- `nix-shell --include nixpkgs=https://github.com/NixOS/nixpkgs/archive/336eda0d07dc5e2be1f923990ad9fdb6bc8e28e3.tar.gz --packages qgis --run 'sudo qgis'` runs fine, but requires `sudo`

## Steps To Reproduce

Steps to reproduce the behavior:

As above

## Expected behavior

QGIS should run successfully on non-NixOS without `sudo`

## Additional context

@schmidtnz reported this to me initially.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-48-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

## Notify maintainers

@NixOS/geospatial

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356000
