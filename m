From: "Redm00us" <Redm00us@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal-hyprland fails to build: "No package 'gbm' found" on NixOS 25.05 (even with overlays and unstable
Date: Fri, 20 Jun 2025 16:38:44 +0000
Message-ID: <418478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418478
X-GitHub-Login: Redm00us
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Describe the bug
>
> When building `xdg-desktop-portal-hyprland` on NixOS 25.05 (flake-based config), the build fails with:
>
> ```
> -- Checking for modules 'wayland-client;wayland-protocols;libpipewire-0.3>=1.1.82;libspa-0.2;libdrm;gbm;hyprlang>=0.2.0;hyprutils;hyprwayland-scanner>=0.4.2'
> --   No package 'gbm' found
> CMake Error at .../FindPkgConfig.cmake:645 (message):
>   The following required packages were not found:
>    - gbm
> ```
>
> ### What I tried
>
> - Added `libgbm`, `mesa`, and `pkg-config` to `buildInputs` and `nativeBuildInputs` via overlays.
> - Explicitly set `PKG_CONFIG_PATH` in overlays and preConfigure hooks.
> - Used both stable and unstable nixpkgs (via overlay and legacyPackages).
> - In an interactive `nix-shell` with `libgbm`, `mesa`, and `pkg-config`, `pkg-config --list-all | grep gbm` works fine if I set `PKG_CONFIG_PATH` manually.
>
> ### What happens
>
> - The build always fails with "No package 'gbm' found" during CMake configuration, even when using the package from unstable.
>
> ### What should happen
>
> - The build should succeed, as all dependencies are present and `gbm.pc` is available in the store.
>
> ### Additional info
>
> - This issue is reproducible on a clean NixOS 25.05 flake setup.
> - The problem is not present in a manual nix-shell, only in the derivation build.
> - See also: [hyprwm/xdg-desktop-portal-hyprland#256](https://github.com/hyprwm/xdg-desktop-portal-hyprland/issues/256) and related closed issues.
>
> **Steps to reproduce:**
> 1. Use NixOS 25.05 with flake-based config.
> 2. Try to build a system with `xdg-desktop-portal-hyprland` (from stable or unstable).
> 3. Observe the build failure.
>
> **Workaround:**  
> Only using `xdg-desktop-portal-gtk` works, but this is not a full solution for Hyprland users.
>
> ---
>
> **Please advise if there is a recommended workaround or if this needs a fix in the derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418478
