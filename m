From: "deng232" <deng232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed editor ldconfig issue
Date: Wed, 23 Oct 2024 23:22:00 +0000
Message-ID: <350810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350810
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
open zed in terminal

### Expected behavior
zed open

### Additional context
terminal output:
```
.... (repeat outputs)
/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libVkLayer_MESA_overlay.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_dzn.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_lvp.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libVkLayer_INTEL_nullhw.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libEGL_mesa.so.0.0.0 is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libGLX_mesa.so.0 is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_virtio.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_intel_hasvk.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_nouveau.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libGLX_mesa.so.0.0.0 is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libGLX_mesa.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_radeon.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libEGL_mesa.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libEGL_mesa.so.0 is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_intel.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libVkLayer_MESA_overlay.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_dzn.so is truncated

/nix/store/vpsla1ivhavzd4fmi95yzmgb4g9rd072-glibc-2.40-36-bin/bin/ldconfig: file /run/opengl-driver-32/lib/libvulkan_lvp.so is truncated

bwrap: Creating new namespace failed: nesting depth or /proc/sys/user/max_*_namespaces exceeded (ENOSPC)
```
config:
```
  zed-fhs = pkgs.buildFHSUserEnv {
    name = "zed";
    targetPkgs = pkgs:
      with pkgs; [
        zed-editor
        nodejs_22
        nodePackages_latest.vscode-json-languageserver
        nixd
        nixpkgs-fmt
        tree-sitter-grammars.tree-sitter-bash
        bash-language-server
      ];
    runScript = "zed";
  };
```
### Notify maintainers
@GaetanLepage
@niklaskorz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.11 (Vicuna), 24.11.20241018.4c2fcb0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/riqkpszjqk02bi1wppfg8ip5xvh102qd-source`
 ```
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350810
