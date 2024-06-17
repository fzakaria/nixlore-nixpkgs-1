From: "RoyDubnium" <RoyDubnium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: VLC segfaults in wayland when loading mkv or webm
Date: Mon, 17 Jun 2024 07:31:31 +0000
Message-ID: <320467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320467
X-GitHub-Login: RoyDubnium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I attempt to open any mkv or webm files in VLC while running Wayland, the program exits with a segmentation fault. This happens even when I disable hardware acceleration in VLC settings.
```
VLC media player 3.0.21 Vetinari (revision 3.0.21-0-gdd8bfdbabe8)
[0000000036f8b520] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
Qt: Session management error: None of the authentication protocols specified are supported
[000000003702afa0] main playlist: playlist is empty
uint DBusMenuExporterDBus::GetLayout(int, int, const QStringList&, DBusMenuLayoutItem&): Condition failed: menu
libEGL warning: egl: failed to create dri2 screen
[0000744508004cd0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 0
[0000744508004cd0] glconv_vaapi_x11 gl error: vaDeriveImage: operation failed
[0000744514171130] main video output error: video output creation failed
[000074452cc769a0] main decoder error: failed to create video output
libEGL warning: egl: failed to create dri2 screen
Segmentation fault (core dumped)
```
 This happens with all current versions of vlc. It appears to go back pretty far as well. The only way I have found to stop this is to install vlc from nixos-23.05. 23.11 still has this issue. I have not yet pinpointed the exact commit that caused vlc to break.

This is the output with the old version:
```
VLC media player 3.0.18 Vetinari (revision 3.0.13-8-g41878ff4f2)
[000000000d1c1520] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
Qt: Session management error: None of the authentication protocols specified are supported
[000000000d261220] main playlist: playlist is empty
[00007f95dc006810] gl gl: Initialized libplacebo v5.264.1 (API v264)
[00007f95dc006810] gl gl: Initialized libplacebo v5.264.1 (API v264)
```
 When I attempt to open a file that is not one of the glitchy ones, it simply outputs this:
```
VLC media player 3.0.21 Vetinari (revision 3.0.21-0-gdd8bfdbabe8)
[000000003382e520] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
Qt: Session management error: None of the authentication protocols specified are supported
[00000000338cdfa0] main playlist: playlist is empty
uint DBusMenuExporterDBus::GetLayout(int, int, const QStringList&, DBusMenuLayoutItem&): Condition failed: menu
libEGL warning: egl: failed to create dri2 screen
[00007f14a8004db0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.21.0
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
libva info: va_openDriver() returns 0
[00007f14a8004db0] glconv_vaapi_x11 gl error: vaDeriveImage: operation failed
[00007f14bc0019d0] main video output error: video output creation failed
[00007f14c4c02150] main decoder error: failed to create video output
[00007f14a80090c0] gl gl: Initialized libplacebo v5.264.1 (API v264)
[00007f14a80090c0] glconv_vdpau gl error: glVDPAUInitNV failed: 0x502

[00007f14a8dbbae0] gl gl: Initialized libplacebo v5.264.1 (API v264)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Log in to a wayland desktop environment
2. Run any recent version of VLC media player `nix run github:NixOS/nixpkgs?ref=nixos-24.05#vlc`
3. Attempt to open an mkv or webm file.

### Expected behavior
VLC media player should play the video as normal, and not crash

### Additional context
I am running the KDE Plasma 6.05 Desktop Environment, running Wayland, with an NVIDIA RTX 3060 graphics card.

### Notify maintainers

@AndersonTorres
@alois31
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-zen1, NixOS, 24.11 (Vicuna), 24.11.20240613.3f84a27`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"musnix, nixos, nixpkgs"`
 - nixpkgs: `/nix/store/2yb39wmx10a5lsm4d2jj7c6h94h36spi-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320467
