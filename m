From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia vaapi drivers accessing wrong device
Date: Thu, 04 Jul 2024 13:01:09 +0000
Message-ID: <324553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324553
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The nvidia vaapi drivers seems to be using the wrong device when following conditions filled
- `hardware.nvidia.prime.sync.enable = true` for prime users or other users without dual graphics
- use wayland

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nvidia vaapi drivers
2. Run `nix-shell -p libva-utils --run 'NVD_LOG=1 NVD_MAX_INSTANCES=10 vainfo'`
3. Force run it on wanted device `nix-shell -p libva-utils --run 'NVD_LOG=1 NVD_MAX_INSTANCES=10 NVD_BACKEND=direct vainfo --display drm --device /dev/dri/renderD128'`
4. Getting different outputs

### Expected behavior
Default command should give the output
```
Trying display: drm
libva info: VA-API version 1.21.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
       323.127074386 [21557-21557] ../src/vabackend.c:2188       __vaDriverInit_1_0 Initialising NVIDIA VA-API Driver: 31
       323.127078434 [21557-21557] ../src/vabackend.c:2197       __vaDriverInit_1_0 Now have 0 (10 max) instances
       323.127080889 [21557-21557] ../src/vabackend.c:2223       __vaDriverInit_1_0 Selecting Direct backend
       323.134908887 [21557-21557] ../src/direct/nv-driver.c: 267            init_nvdriver Initing nvdriver...
       323.134935129 [21557-21557] ../src/direct/nv-driver.c: 285            init_nvdriver NVIDIA kernel driver version: 555.58, major version: 555, minor version: 58
       323.134939999 [21557-21557] ../src/direct/nv-driver.c: 292            init_nvdriver Got dev info: 100 1 2 6
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.21 (libva 2.22.0)
vainfo: Driver version: VA-API NVDEC driver [direct backend]
vainfo: Supported profile and entrypoints
      VAProfileMPEG2Simple            :    VAEntrypointVLD
      VAProfileMPEG2Main              :    VAEntrypointVLD
      VAProfileVC1Simple              :    VAEntrypointVLD
      VAProfileVC1Main                :    VAEntrypointVLD
      VAProfileVC1Advanced            :    VAEntrypointVLD
      VAProfileH264Main               :    VAEntrypointVLD
      VAProfileH264High               :    VAEntrypointVLD
      VAProfileH264ConstrainedBaseline:    VAEntrypointVLD
      VAProfileHEVCMain               :    VAEntrypointVLD
      VAProfileVP8Version0_3          :    VAEntrypointVLD
      VAProfileVP9Profile0            :    VAEntrypointVLD
      VAProfileAV1Profile0            :    VAEntrypointVLD
      VAProfileHEVCMain10             :    VAEntrypointVLD
      VAProfileHEVCMain12             :    VAEntrypointVLD
      VAProfileVP9Profile2            :    VAEntrypointVLD
      VAProfileHEVCMain444            :    VAEntrypointVLD
      VAProfileHEVCMain444_10         :    VAEntrypointVLD
      VAProfileHEVCMain444_12         :    VAEntrypointVLD
       323.408228975 [21557-21557] ../src/vabackend.c:2098              nvTerminate Terminating 0x10c0f8e0
       323.408987517 [21557-21557] ../src/vabackend.c:2112              nvTerminate Now have 0 (10 max) instances
```

different from
```
Trying display: wayland
libva info: VA-API version 1.21.0
libva info: User environment variable requested driver 'nvidia'
libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
libva info: Found init function __vaDriverInit_1_0
        26.988146755 [4790-4790] ../src/vabackend.c:2188       __vaDriverInit_1_0 Initialising NVIDIA VA-API Driver: 40
        26.988156862 [4790-4790] ../src/vabackend.c:2197       __vaDriverInit_1_0 Now have 0 (10 max) instances
        26.988163853 [4790-4790] ../src/vabackend.c:2223       __vaDriverInit_1_0 Selecting Direct backend
        26.996992901 [4790-4790] ../src/backend-common.c:  31            isNvidiaDrmFd Invalid driver for DRM device: amdgpu
        26.997000376 [4790-4790] ../src/vabackend.c:2248       __vaDriverInit_1_0 Exporter failed
libva error: /run/opengl-driver/lib/dri/nvidia_drv_video.so init failed
libva info: va_openDriver() returns 1
vaInitialize failed with error code 1 (operation failed),exit
```

### Additional context
This error results in web browser being unable to use webgl/webgpu i couldn't find any way to force them to run on dgpu so went back to using offload where default env var make firefox/librewolf work
ref:
https://github.com/elFarto/nvidia-vaapi-driver/issues/299
https://github.com/elFarto/nvidia-vaapi-driver/issues/213

### Notify maintainers

@afh 
@NickCao 
@Kiskae 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240701.00d80d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos, nixpkgs"`
 - channels(ciflire): `""`
 - nixpkgs: `/nix/store/j4jzjbr302cw5bl0n3pch5j9bh5qwmaj-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324553
