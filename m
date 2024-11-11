From: "otisdog8" <otisdog8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kvantum theming broken on qt5
Date: Mon, 11 Nov 2024 21:07:48 +0000
Message-ID: <355277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355277
X-GitHub-Login: otisdog8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On qt5 apps like qt5ct, kvantum doesn't recognize the theme if the theme is installed from a package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install kvantum (6 and 5), sweet/sweet-nova
2.Set the kvantum theme to Sweet
3.Try using qt5ct with kvantum
4. Try using qt6ct with kvantum to see it correctly applies the theme

### Expected behavior
qt5ct adops the kvantum theme when you set the theme.



### Screenshots
qt5ct:
![image](https://github.com/user-attachments/assets/2de46d28-5f5f-43b5-8619-e8b5c95e397b)
qt6ct:
![image](https://github.com/user-attachments/assets/45466463-d367-4aa5-a1f4-9e0fc67d00bb)


### Additional context

Looks like kvantum5 isn't searching /run/current-system/...

strace for qt5ct:
```
access("/home/jrt/.config/Kvantum/kvantum.kvconfig", F_OK) = 0
statx(AT_FDCWD, "/home/jrt/.config/Kvantum/kvantum.kvconfig", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID|STATX_SUBVOL, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=22, ...}) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2852, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2852, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2852, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2852, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2852, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2852, ...}, 0) = 0
brk(0x1e1a8000)                         = 0x1e1a8000
access("/home/jrt/.config/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.config/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.themes/Sweet/Kvantum/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.themes/Sweet/Kvantum/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.local/share/themes/Sweet/Kvantum/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.local/share/themes/Sweet/Kvantum/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/themes/Sweet/Kvantum/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/themes/Sweet/Kvantum/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/themes/Sweet/Kvantum/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/themes/Sweet/Kvantum/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/themes/Sweet/Kvantum/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/themes/Sweet/Kvantum/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/themes/Sweet/Kvantum/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/g29mwbpfkgapfqc7xp6r9lj5b2xchmlw-qtstyleplugin-kvantum5-1.1.3/share/themes/Sweet/Kvantum/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
```

strace for qt6ct (note how it looks at the correct paths):
```
access("/home/jrt/.config/Kvantum/kvantum.kvconfig", F_OK) = 0
statx(AT_FDCWD, "/home/jrt/.config/Kvantum/kvantum.kvconfig", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID|STATX_SUBVOL, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=22, ...}) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2852, ...}, 0) = 0
newfstatat(AT_FDCWD, "/etc/localtime", {st_mode=S_IFREG|0444, st_size=2852, ...}, 0) = 0
brk(0x269eb000)                         = 0x269eb000
brk(0x26a10000)                         = 0x26a10000
access("/home/jrt/.config/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.config/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.themes/Sweet/Kvantum/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.themes/Sweet/Kvantum/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.local/share/themes/Sweet/Kvantum/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/home/jrt/.local/share/themes/Sweet/Kvantum/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/home/jrt/.local/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/nix/store/15648yc4kfs70cv12dx440lwsqxkl5lk-qt6ct-0.9/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/nix/store/hlrlp74srn7sgas0x8qx5ak78c1hf8g2-desktops/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/home/jrt/.nix-profile/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/nix/profile/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/home/jrt/.local/state/nix/profile/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/etc/profiles/per-user/jrt/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID|STATX_SUBVOL, stx_attributes=0, stx_mode=S_IFDIR|0555, stx_size=0, ...}) = 0
statx(AT_FDCWD, "/nix/var/nix/profiles/default/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/run/current-system/sw/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID|STATX_SUBVOL, stx_attributes=0, stx_mode=S_IFDIR|0555, stx_size=814, ...}) = 0
access("/etc/profiles/per-user/jrt/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/etc/profiles/per-user/jrt/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/etc/profiles/per-user/jrt/share/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/run/current-system/sw/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = 0
access("/run/current-system/sw/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = 0
statx(AT_FDCWD, "/run/current-system/sw/share/Kvantum/Sweet/Sweet.kvconfig", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID|STATX_SUBVOL, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=9112, ...}) = 0
access("/run/current-system/sw/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = 0
statx(AT_FDCWD, "/home/jrt/.local/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/nix/store/15648yc4kfs70cv12dx440lwsqxkl5lk-qt6ct-0.9/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/nix/store/hlrlp74srn7sgas0x8qx5ak78c1hf8g2-desktops/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/home/jrt/.nix-profile/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/nix/profile/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/home/jrt/.local/state/nix/profile/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/etc/profiles/per-user/jrt/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID|STATX_SUBVOL, stx_attributes=0, stx_mode=S_IFDIR|0555, stx_size=0, ...}) = 0
statx(AT_FDCWD, "/nix/var/nix/profiles/default/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, 0x7ffc9b9d5ad0) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/run/current-system/sw/share/Kvantum", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID|STATX_SUBVOL, stx_attributes=0, stx_mode=S_IFDIR|0555, stx_size=814, ...}) = 0
access("/etc/profiles/per-user/jrt/share/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/etc/profiles/per-user/jrt/share/Kvantum/Sweet/Sweet.kvconfig", F_OK) = -1 ENOENT (No such file or directory)
access("/etc/profiles/per-user/jrt/share/Kvantum/Sweet/Sweet.svg", F_OK) = -1 ENOENT (No such file or directory)
access("/run/current-system/sw/share/Kvantum/Sweet/Sweet.svg", F_OK) = 0
```

This seems to be caused by this upstream change: https://github.com/tsujan/Kvantum/commit/6a4053af6d5d356e74ed2307128004f828d18555 which made the patch we apply to search XDG_DATA_DIRS no longer go into the qt5 build of kvantum.

### Notify maintainers

@Scrumplex
@romildo 

 ## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0-rc6, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355277
