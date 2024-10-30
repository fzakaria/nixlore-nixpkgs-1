From: "ilyasturki" <ilyasturki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lmstudio: does not default to Wayland on NixOS despite NIXOS_OZONE_WL flag
Date: Wed, 30 Oct 2024 20:53:04 +0000
Message-ID: <352459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352459
X-GitHub-Login: ilyasturki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`lmstudio` does not open using the Wayland backend by default on NixOS, even with the `environment.sessionVariables.NIXOS_OZONE_WL = "1";` flag enabled. While other Electron-based applications like Obsidian and VS Code correctly open on Wayland, `lmstudio` defaults to X11 and requires manual flags (`--enable-features=WaylandWindowDecorations --ozone-platform-hint=auto`) to open using Wayland.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable Wayland for Electron apps on NixOS with `environment.sessionVariables.NIXOS_OZONE_WL = "1";`.
2. Install and launch `lmstudio`.
3. Observe that `lmstudio` opens with the X11 backend by default.
4. Relaunch `lmstudio` with `--enable-features=WaylandWindowDecorations --ozone-platform-hint=auto` to confirm it opens with Wayland.

### Expected behavior
`lmstudio` should detect the `NIXOS_OZONE_WL` flag and open using the Wayland backend by default, without requiring additional command-line flags.

### Additional context
This issue seems specific to `lmstudio` in contrast to other Electron apps like obsidian or vscode on NixOS that respect the Wayland backend configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352459
