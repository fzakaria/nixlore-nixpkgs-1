From: "reethfx" <reethfx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `hyprland` package it's broken on the unstable `nixpkgs` version
Date: Tue, 03 Sep 2024 08:54:23 +0000
Message-ID: <339206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339206
X-GitHub-Login: reethfx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Apparently, when you input `hyprland` as a system package with the declaration:
```nix
#configuration.nix

  programs.hyprland = {
    enable = true;
  };

```
It fails to build by wayland-scanner dependence on the CMake process when switching NixOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable flakes on the unestable version of `nixpkgs`
2. Declare Home-Manager 
3. Input the Hyprland package in the `configuration.nix` file

### Expected behavior
When building the system with `nixos-rebuild switch --flake .#yourHostname` it should permit Hyprland to be build in the system and configured via Home-Manager.

### Screenshots
```console
[user@system:~]$ nix log /nix/store/79j2d16flwr56pkfrw8x2907j3q2pld1-xdg-desktop-portal-hyprland-1.3.3.drv"
-- Configuring done (45.6s)
CMake Error in CMakeLists.txt:
  Imported target "PkgConfig::deps" includes non-existent path

    "/nix/store/0ikl83z4h69imxkwsly3hcm424f7wi7j-wayland-scanner-1.23.0-dev/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in CMakeLists.txt:
  Imported target "PkgConfig::deps" includes non-existent path

    "/nix/store/0ikl83z4h69imxkwsly3hcm424f7wi7j-wayland-scanner-1.23.0-dev/include"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



...skipping...

```

```console
[user@system:~]$ nixos-rebuild switch --flake .#yourHostname
error: builder for '/nix/store/79j2d16flwr56pkfrw8x2907j3q2pld1-xdg-desktop-portal-hyprland-1.3.3.drv' failed with exit code 1;
       last 10 log lines:
       > -- Generating done (0.0s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     CMAKE_POLICY_DEFAULT_CMP0025
       >
       > 
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run 'nix log /nix/store/79j2d16flwr56pkfrw8x2907j3q2pld1-xdg-desktop-portal-hyprland-1.3.3.drv'.
error: 1 dependencies of derivation '/nix/store/xkbr06bbsjl9iiv0v1fqzhp9j6cj1p58-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4lh5k2wyj8ybl7bc1wm4nl8pl81m77yw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zxnmyxvay6s5kyd0dywa8n26qy8biwf9-nixos-system-beherit-24.11.20240901.b833ff0.drv' failed to build
```
---

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.05 (Uakari), 24.05.4396.ae2fc9e0e42c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339206
