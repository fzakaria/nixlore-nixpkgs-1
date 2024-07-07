From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-vaapi-driver: init fails
Date: Sun, 07 Jul 2024 23:35:04 +0000
Message-ID: <325376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325376
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The driver initialization function fails every time.

 NVD_LOG=1 vainfo
```      
Trying display: wayland
libva info: VA-API version 1.21.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
      4004.036737070 [108942-108942] ../src/vabackend.c: 168                     init CUDA ERROR 'unknown error' (999)

libva info: Found init function __vaDriverInit_1_0
      4004.036760315 [108942-108942] ../src/vabackend.c:2188       __vaDriverInit_1_0 Initialising NVIDIA VA-API Driver: 40
      4004.036762314 [108942-108942] ../src/vabackend.c:2197       __vaDriverInit_1_0 Now have 0 (0 max) instances
      4004.036764039 [108942-108942] ../src/vabackend.c:2223       __vaDriverInit_1_0 Selecting Direct backend
      4004.043594504 [108942-108942] ../src/direct/nv-driver.c: 267            init_nvdriver Initing nvdriver...
      4004.043614921 [108942-108942] ../src/direct/nv-driver.c: 285            init_nvdriver NVIDIA kernel driver version: 555.42.02, major version: 555, minor version: 42
      4004.043618421 [108942-108942] ../src/direct/nv-driver.c: 292            init_nvdriver Got dev info: 100 1 2 6
      4004.046716108 [108942-108942] ../src/direct/direct-export-buf.c:  27       findGPUIndexFromFd CUDA ERROR 'initialization error' (3)

      4004.046723471 [108942-108942] ../src/vabackend.c:2253       __vaDriverInit_1_0 CUDA ERROR 'initialization error' (3)

libva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
libva info: va_openDriver() returns 1
vaInitialize failed with error code 1 (operation failed),exit
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Own an Nvidia card
2. Install drivers
3. Attempt to use a libva application, e.g.: `vainfo`

### Expected behavior

The driver initialization function works properly, along with the program trying to call it.

### Additional context
elFarto/nvidia-vaapi-driver#299

### Notify maintainers

@Kiskae @NickCao

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-beta.1`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```
Note: I am on the LTS kernel, because wlroots compositors and Hyprland don't work on latest+Nvidia for some reason.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325376
