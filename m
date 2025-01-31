From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nvidia] Steam: Hardware accelerated clip export is broked
Date: Fri, 31 Jan 2025 20:12:11 +0000
Message-ID: <378346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378346
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Greetings.

Steam clip export/share is not working. When I try to save a clip to my SSD, I get the error: `Failed to export, try again (2)`
If I'm trying to share a clip with someone on my friends list, nothing happens.

It used to work before but broke after a Steam update, I think. Maybe it's a Steam bug, not sure..

### Steps to reproduce

1: Go to steam option -> game recording.
Enable GPU hardware encoding.
Enable HEVC ( H.265) video codec.

2: Record a bit of gameplay.

3: Try to share clip with someone on your friend list/save recorded clip

4: Nothing happens



### Expected behaviour

4: clip succesfully shared in steam/saved locally

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Trying to save clip with H.265 
```shell
Starting export of clip clip_730_20250131_194425
Exporting/previewing from MPD files /home/veilfear/.local/share/Steam/userdata/104421425/gamerecordings/clips/clip_730_20250131_194425/video/bg_730_20250131_170212/session.mpd
[export] Starting for file: /home/veilfear/Media/Counter-Strike 2 - 2025-01-31 21-44-21.mp4
[export] Failed to make initial encoder
Export failed with error code Failure
```
with software encoder:
```
Starting export of clip clip_730_20250131_190303
Exporting/previewing from MPD files /home/veilfear/.local/share/Steam/userdata/104421425/gamerecordings/clips/clip_730_20250131_190303/video/bg_730_20250131_170212/session.mpd
[export] Starting for file: /home/veilfear/Media/Counter-Strike 2 - 2025-01-31 21-03-01 - You were killed by Shishan.mp4
libav: libva: dlopen of /run/opengl-driver/lib/dri/nvidia_drv_video.so failed: /run/opengl-driver/lib/dri/nvidia_drv_video.so: wrong ELF class: ELFCLASS64
libav: libva: dlopen of /run/opengl-driver/lib/dri/nvidia_drv_video.so failed: /run/opengl-driver/lib/dri/nvidia_drv_video.so: wrong ELF class: ELFCLASS64
libav: libva: /run/opengl-driver-32/lib/dri/nvidia_drv_video.so init failed
libav: libva: /run/opengl-driver-32/lib/dri/nvidia_drv_video.so init failed
libav: Failed to initialise VAAPI connection: 1 (operation failed).
libav: Failed to initialise VAAPI connection: 1 (operation failed).
[export] [try_hardware=true][codec=1][bitrate=22000][framerate=60][width=2560][height=1440][encoder_hardware=1]
[export] Processing file: /home/veilfear/.local/share/Steam/userdata/104421425/gamerecordings/clips/clip_730_20250131_190303/video/bg_730_20250131_170212/session.mpd
[export] - Decoder: Software - Video: hevc (Main) (hev1 / 0x31766568), yuvj420p(pc, bt709), 2560x1440 [SAR 1:1 DAR 16:9], 0 kb/s
[export] - Encoder: x264 software encoder (width=2560)(height=1440)(timebase=1/1000000)
[export] Dropped 3 frames
[export] Completed for file (25511ms): /home/veilfear/Media/Counter-Strike 2 - 2025-01-31 21-03-01 - You were killed by Shishan.mp4
Export finished
```

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0-Veil, NixOS, 25.05 (Warbler), 25.05.20250131.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, Nix alternative) 2.91.1`
 - System type: x86_64-linux
 - Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
 - Features: gc, signed-caches
 - Store directory: /nix/store
 - State directory: /nix/var/nix
 - Data directory: /nix/store/n57d9zp9y9s0v2xz5mwz5fm898fmrz7v-lix-2.91.1/share
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/g80zhv6l27v02a6dhsngg1a8hwl2lwpk-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@Atemu @K900 @mkg20001 @jagajaga 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378346
