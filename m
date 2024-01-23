From: "universenox" <universenox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recent update causes VLC to segfault
Date: Tue, 23 Jan 2024 04:14:05 +0000
Message-ID: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083
X-GitHub-Login: universenox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VLC starts segfaulting at this commit 383b6ee4efb30834611e94ab754d538a26b4c21e (the previous does not segfault).

Here's the error output:
```
$ ./result/bin/cvlc <file>.mkv
VLC media player 3.0.20 Vetinari (revision 3.0.20-0-g6f0d0ab126b)
[0000000001edda10] dummy interface: using the dummy interface module...
[ass] libass API version: 0x1701000
[ass] libass source: tarball: 0.17.1
[ass] Shaper: FriBidi 1.0.13 (SIMPLE) HarfBuzz-ng 7.3.0 (COMPLEX)
[ass] Using font provider fontconfig
[00007fd1200078a0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.20.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_20
libva info: va_openDriver() returns 0
[00007fd1200078a0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.20.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_20
libva info: va_openDriver() returns 0
[00007fd13cc18c50] avcodec decoder: Using OpenGL/VAAPI backend for VDPAU for hardware decoding
zsh: segmentation fault (core dumped)  ./result/bin/cvlc 
```
here's my system info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.13, NixOS, 24.05 (Uakari), 24.05.20240121.612f972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
I have an Optimus laptop btw.

successful output looks like this:
```
VLC media player 3.0.20 Vetinari (revision 3.0.20-0-g6f0d0ab126b)
[0000000001cc10f0] dummy interface: using the dummy interface module...
[ass] libass API version: 0x1701000
[ass] libass source: tarball: 0.17.1
[ass] Shaper: FriBidi 1.0.13 (SIMPLE) HarfBuzz-ng 7.3.0 (COMPLEX)
[ass] Using font provider fontconfig
[00007fee6c0078a0] gl gl: Initialized libplacebo v5.264.1 (API v264)
libva info: VA-API version 1.20.0
libva info: Trying to open /run/opengl-driver/lib/dri/iHD_drv_video.so
libva info: Found init function __vaDriverInit_1_20
libva info: va_openDriver() returns 0
[00007fee88c1f630] avcodec decoder: Using Intel iHD driver for Intel(R) Gen Graphics - 23.3.5 () for hardware decoding
```
@SuperSandro2000
Seems related to https://github.com/NixOS/nixpkgs/issues/45508

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283083
