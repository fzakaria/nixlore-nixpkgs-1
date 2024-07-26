From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpv: cannot take screenshots in AVIF, JXL or WebP
Date: Fri, 26 Jul 2024 09:21:02 +0000
Message-ID: <330125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330125
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `screenshot-format` to `avif`, `jxl` or `webp`
2. Press "s", "S", or "Ctrl+s"
3. See error

### Expected behavior
Taking screenshots in these formats works.

### Screenshots
If applicable, add screenshots to help explain your problem.
```
mpv --screenshot-avif-encoder=dav1d ~/Downloads/How\ to\ Start\ Adding\ Modularity\ to\ your\ NixOS\ Config\ \[bV3hfalcSKs\].mp4
 (+) Video --vid=1 (*) (vp9 1920x1080 60.000fps)
 (+) Audio --aid=1 (*) (aac 2ch 44100Hz)
Using hardware decoding (nvdec).
AO: [pipewire] 192000Hz stereo 2ch double
VO: [gpu-next] 1920x1080 cuda[nv12]
[screenshot] Could not open libavcodec encoder for saving images
[screenshot] Error writing file '/home/lukas/Pictures/Screenshots/mpv/How to Start Adding Modularity to your NixOS Config [bV3hfalcSKs].mp4_2024-07-26-11-04-40_00:00:00.883.jxl'!
Error writing screenshot!
[screenshot] Could not find encoder 'libaom-av1', for saving images
[screenshot] Error writing file '/home/lukas/Pictures/Screenshots/mpv/How to Start Adding Modularity to your NixOS Config [bV3hfalcSKs].mp4_2024-07-26-11-21-42_00:00:01.867.avif'!
Error writing screenshot!
[screenshot] Could not open libavcodec encoder for saving images
[screenshot] Error writing file '/home/lukas/Pictures/Screenshots/mpv/How to Start Adding Modularity to your NixOS Config [bV3hfalcSKs].mp4_2024-07-26-11-22-33_00:00:00.950.webp'!
Error writing screenshot!
```
my mpv config
```
screenshot-format = "jxl";
screenshot-avif-pixfmt = "yuv420p10le";
# screenshot_$FILENAME_$YEAR-$MONTH-$DAY-$HOURS-$MINUTES-$SECONDS_$PLAYBACKTIME_INCL_MILLISECONDS;
screenshot-template = "%f_%tY-%tm-%td-%tH-%tM-%tS_%P";
screenshot-dir = "~/Pictures/Screenshots/mpv";
screenshot-tag-colorspace = "no";
screenshot-high-bit-depth = "yes";
autofit = "50%";
audio-channels = "stereo";
audio-normalize-downmix = "yes";
vo = "gpu-next";
hwdec = "auto";
#tone-mapping=clip;
af = "lavfi=[loudnorm=I=-16]";
screenshot-sw = "yes";
```
### Additional context
I've using different decoders for `avif` but none of them work.
Setting `screenshot-avif-encoder` to `libsvtav1` takes the screenshot without error but the file is corrupted and cannot be opened.

### Notify maintainers

@AndersonTorres
@fpletz
@globin
@Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.20240724.d0907b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/svas0rbjm1vfiqhls8rmzcygwiwvcj32-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330125
