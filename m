From: "0x53A" <0x53A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Sun, 08 Mar 2026 15:44:32 +0000
Message-ID: <363068.c4019294684@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-4019294684
X-GitHub-Login: 0x53A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

super-T blocks the whole desktop, every time, not just the first, for around 2 seconds.

I've run strace and asked Claude to analyse the trace.

the result is:

> **260,530 `statx()` syscalls**, of which **259,948 return ENOENT**, as KWin searches through **81 nix store paths** in `XDG_DATA_DIRS` for theme files.

# KDE Plasma Tiling (Super+T) Performance Bug on NixOS

## Summary

Pressing Super+T to open the KDE Plasma tiling editor causes a ~2-7 second freeze of the entire compositor. The root cause is **260,530 `statx()` syscalls**, of which **259,948 return ENOENT**, as KWin searches through **81 nix store paths** in `XDG_DATA_DIRS` for theme files.

This happens every time, not just on first use. It's a NixOS-specific issue caused by the long `XDG_DATA_DIRS` containing a store path for every KDE dependency.

## Environment

- NixOS 25.11 (Xantusia)
- KDE Plasma 6.6.1 (kwin_wayland)
- Kernel 6.19.3
- Intel Raptor Lake-P (Iris Xe Graphics)

## Reproduction

1. Log into KDE Plasma Wayland session
2. Press Super+T
3. Compositor freezes for ~2-7 seconds before the tile editor overlay appears

## Analysis

### Tracing command
```sh
sudo timeout 15 strace -p $(pidof kwin_wayland) -f -tt -e trace=!write,read -o /tmp/kwin_trace2.txt
```
Then press Super+T during the 15-second window.

### Syscall breakdown for main thread (pid 1954)
```sh
grep '^\s*1954' /tmp/kwin_trace2.txt | grep -oP '\w+\(' | sort | uniq -c | sort -rn | head -15
```
```
 260530 statx(
   2889 access(
   1597 getpid(
   1182 newfstatat(
   1076 ioctl(
    268 futex(
    162 close(
    153 ppoll(
     69 sendmsg(
     60 fcntl(
     54 poll(
     50 mmap(
     48 rt_sigprocmask(
     40 _IOC(
     30 recvmsg(
```
`statx()` dominates at 260K calls out of ~268K total syscalls.

### Almost all stat calls fail with ENOENT
```sh
grep '^\s*1954.*statx.*ENOENT' /tmp/kwin_trace2.txt | wc -l
```
```
259948
```
99.97% of the `statx()` calls return "No such file or directory".

### 81 unique nix store paths are searched
```sh
grep '^\s*1954.*statx' /tmp/kwin_trace2.txt | grep -oP '/nix/store/[^/]+' | sort -u | wc -l
```
```
81
```
### What the stat calls look like

For each theme file (e.g. `translucent/colors`), KWin walks every store path in `XDG_DATA_DIRS`:
```
statx(AT_FDCWD, "/home/lukas/.local/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/7jnqd4dw84h6msi52i9hnzlx6kngyz0p-kwin-6.6.1/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/an014ayfg6dri9a91rl18gc89x6ijd38-kscreenlocker-6.6.1/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/f9jh0jm73dcf6c0bjhsa5j0kvq4glcay-libplasma-6.6.1/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/da92irax7h6lm7lxhi4idrmqr3pzwv2r-kparts-6.23.0/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/s2llc5y2wwzbcrwr70056rc9m6q1kva8-libkscreen-6.6.1/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/0pkr6ng8nk6lb2gnygh8xr1k1l2f1r9j-kauth-6.23.0/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/m5vjssrfski4azp9qvhfkla4jazmj9fl-kpipewire-6.6.1/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/zvhi0igbs36m1sw233slad8035nxzgns-kholidays-6.23.0/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/01j36m55qgy9xnc5avvk5ychm10c7cp0-kdeclarative-6.23.0/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/sxdh8v31v6hyhhcsq1zxn21w8k9gaf57-breeze-6.6.1/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
statx(AT_FDCWD, "/nix/store/bv5swcgyc41klc8al0k76s8f8wwzbxz8f-frameworkintegration-6.23.0/share/plasma/desktoptheme/default/translucent/colors", ...) = -1 ENOENT
... (repeated for 81 store paths)
```
Files that do exist (like `button.svgz`) are also stat'd multiple times redundantly:
```
statx(AT_FDCWD, "/nix/store/f9jh0jm73dcf6c0bjhsa5j0kvq4glcay-libplasma-6.6.1/share/plasma/desktoptheme/default/widgets/button.svgz", ...) = 0
statx(AT_FDCWD, "/nix/store/f9jh0jm73dcf6c0bjhsa5j0kvq4glcay-libplasma-6.6.1/share/plasma/desktoptheme/default/widgets/button.svgz", ...) = 0
statx(AT_FDCWD, "/nix/store/f9jh0jm73dcf6c0bjhsa5j0kvq4glcay-libplasma-6.6.1/share/plasma/desktoptheme/default/widgets/button.svgz", ...) = 0
statx(AT_FDCWD, "/nix/store/f9jh0jm73dcf6c0bjhsa5j0kvq4glcay-libplasma-6.6.1/share/plasma/desktoptheme/default/widgets/button.svgz", ...) = 0
statx(AT_FDCWD, "/nix/store/f9jh0jm73dcf6c0bjhsa5j0kvq4glcay-libplasma-6.6.1/share/plasma/desktoptheme/default/widgets/button.svgz", ...) = 0
statx(AT_FDCWD, "/nix/store/f9jh0jm73dcf6c0bjhsa5j0kvq4glcay-libplasma-6.6.1/share/plasma/desktoptheme/default/widgets/button.svgz", ...) = 0
```
### Timeline from first trace (network/ipc only)

An earlier trace with `-e trace=network,ipc` revealed the 7.5s gap more clearly since it only captured IPC:
```
16:24:57.985  pid 1967 sends D-Bus message to /VirtualDesktop, gets EAGAIN
              --- 7.5 second gap (main thread busy with statx) ---
16:25:05.459  pid 1954 receives on Wayland client socket
16:25:05.693  D-Bus message with "Edit Tiles" finally sent
```
## Root Cause

On NixOS, `XDG_DATA_DIRS` contains a store path for every KDE-related package (81 in this case). When libplasma looks up a theme file, it searches through each `$dir/share/plasma/desktoptheme/...` path sequentially. With hundreds of theme files to resolve and 81 paths to search for each, this results in 260K `statx()` calls.

On a conventional distro, `XDG_DATA_DIRS` typically contains just `/usr/share` and `/usr/local/share`, so the same lookup requires ~2 stat calls per file instead of ~81.

Two sub-problems compound the issue:
1. **No negative caching** — libplasma doesn't cache ENOENT results, so the same non-existent paths are stat'd repeatedly across lookups
2. **No result caching** — even files that are found successfully (e.g. `button.svgz`) are stat'd 6+ times redundantly
