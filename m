From: "tom-wegener" <tom-wegener@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: not possible to add avro-c to cmake project
Date: Mon, 23 Sep 2024 11:08:46 +0000
Message-ID: <343938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343938
X-GitHub-Login: tom-wegener
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add avro-c via buildinputs to a flake
2. try to find it via cmake but it cannot find zlib and so it cannot use avro-c.

### Expected behavior
CMake finds avro-c and all their dependencies.

### Additional context
```
-- Checking for module 'avro-c'
--   Package '@ZLIB_PKG@', required by 'avro-c', not found
CMake Error at /nix/store/8x1ql0gmmwgzx9v359rqb0cchmkisgq0-cmake-cursesUI-qt5UI-3.29.2/share/cmake-3.29/Modules/FindPkgConfig.cmake:634 (message):
  The following required packages were not found:

   - avro-c

Call Stack (most recent call first):
  /nix/store/8x1ql0gmmwgzx9v359rqb0cchmkisgq0-cmake-cursesUI-qt5UI-3.29.2/share/cmake-3.29/Modules/FindPkgConfig.cmake:862 (_pkg_check_modules_internal)
  core/CMakeLists.txt:49 (pkg_check_modules)
```

### Notify maintainers

@lblasc 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[tomw@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.05 (Uakari), 24.05.20240920.944b2ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/tomw/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/tomw/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/tomw/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/tomw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/n7q2xf3vhr8j85hfm7sfy5w048dbry2f-gnome-settings-daemon-46.0/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/ndg5v9y81lchij6mkl4i0k2vbjhw88k9-lix-2.91.0/share`
 - nixpkgs: `/nix/store/s8pb2vy9zdjxlc5gr2iwkkm9y5gqr4ph-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343938
