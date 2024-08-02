From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv vaapi support
Date: Fri, 02 Aug 2024 12:06:27 +0000
Message-ID: <331756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331756
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
不能使用vaapi 只能vaapi-copy
![screenshot-2024-08-02--19:39:54](https://github.com/user-attachments/assets/39de42a5-38cc-4fae-bc7c-6985598b9f4d)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setting hwdec=vaapi in mpv.conf will
```
[   0.369][d][dyn_menu] commit menu items: menu-data
[   0.370][v][vo/gpu-next] Assuming 165.000000 FPS for display sync.
[   0.370][v][vd] Container reported FPS: 23.976024
[   0.370][v][vd] Codec list:
[   0.370][v][vd]     hevc - HEVC (High Efficiency Video Coding)
[   0.370][v][vd]     hevc_v4l2m2m (hevc) - V4L2 mem2mem HEVC decoder wrapper
[   0.370][v][vd]     hevc_cuvid (hevc) - Nvidia CUVID HEVC decoder
[   0.370][v][vd] Opening decoder hevc
[   0.370][v][vd] Looking at hwdec hevc-vaapi...
[   0.370][v][vo/gpu-next] Loading hwdec drivers for format: 'vaapi'
[   0.370][v][vo/gpu-next] Loading hwdec driver 'vaapi'
[   0.370][v][vo/gpu-next/vaapi] libplacebo dmabuf interop requires support for PL_HANDLE_DMA_BUF import.
[   0.370][v][vo/gpu-next/vaapi] VAAPI hwdec only works with OpenGL or Vulkan backends.
[   0.370][v][vo/gpu-next] Loading failed.
[   0.370][v][vd] Could not create device.
[   0.370][v][vd] Using software decoding.
[   0.371][v][vd] Detected 12 logical cores.
```
Poor -copy performance Loses frames in high bitrate videos.

2.
mpv.conf
```
hwdec=vaapi
gpu-context=wayland
```
```
[   0.000][d][file] resize stream to 131072 bytes, drop 0 bytes
[   0.000][d][file] Stream opened successfully.
[   0.000][e][cplayer] Error parsing option gpu-api (option parameter could not be parsed)
[   0.000][e][cplayer] /home/xt/.config/mpv/mpv.conf:15: setting option gpu-api='d3d11' failed.
[   0.000][e][cplayer] Error parsing option window-corners (option not found)
[   0.000][e][cplayer] /home/xt/.config/mpv/mpv.conf:70: setting option window-corners='roundsmall' failed.
[   0.000][v][cplayer] Applying profile 'default'...
```
### Expected behavior
Play using vaapi

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I have used alpine mpv's, they are vaapi and the context is shown as wayland instead of waylandvk

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240731.9f918d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331756
