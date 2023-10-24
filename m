From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: onagre doesn't start under XFCE
Date: Tue, 24 Oct 2023 20:20:27 +0000
Message-ID: <263224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263224
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `onagre` application (from the same-named package) doesn't start under XFCE, complaining that it can't find `libX11.so.6` or `libX11.so`. I suspect it won't start under any X Window desktop environment.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.xserver.desktopManager.xfce.enable = true;`
2. `environment.systemPackages = [ pkgs.onagre ];`
3. Log into XFCE, run `xfce4-terminal`.
4. Try to run `onagre` from the terminal.

### Expected behavior
The application starts and show some kind of GUI.

### Screenshots
```console
paul@nixos:~/ > onagre 
Failed to parse theme:
Failed to open config file
Failing back to default theme
thread 'main' panicked at 'Failed to initialize any backend! Wayland status: NoCompositorListening X11 status: LibraryOpenError(OpenError { kind: Library, detail: "opening library failed (libX11.so.6: cannot open shared object file: No such file or directory); opening library failed (libX11.so: cannot open shared object file: No such file or directory)" })', /build/cargo-vendor-dir/winit-0.26.1/src/platform_impl/linux/mod.rs:619:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

### Additional context
Looks like the application does dynamic discovery of a graphics system, and fails to find any because X libraries are not at their usual location in `/usr/lib`.

### Notify maintainers

ping @jfvillablanca

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.59, NixOS, 23.05 (Stoat), 23.05.4448.5550a85a087c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(paul): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263224
