From: "SamueleFacenda" <SamueleFacenda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No hardware acceleration in photoprism
Date: Mon, 07 Oct 2024 10:23:46 +0000
Message-ID: <347056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347056
X-GitHub-Login: SamueleFacenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Photoprism cannot access gpu device
Transcoding a video on my old pc takes 20 minutes of full cpu instead of <1m with intel hardware acceleration (on the same device).
settings `systemd.services.photoprism.serviceConfig.PrivateDevices = lib.mkForce false` fixes the problem.
### Steps To Reproduce
Steps to reproduce the behavior:
1. set `PHOTOPRISM_FFMPEG_ENCODER = "vaapi";` in photoprism settings
2. open a video that was never opened  in the web interface

### Expected behavior
Ffmpeg should be able to use h264_vaapi to access the integrated gpu and transcode the video in less than a minute and without freezing my computer for ~20 minutes.

### Screenshots
logs:
```
6:04+02:00" level=warning msg="h264_vaapi: failed to transcode videos/P1110432.MP4 [2.108450453s]"
6:04+02:00" level=info msg="libx264: transcoding videos/P1110432.MP4 to avc"
0:05+02:00" level=info msg="libx264: created P1110432.MP4.avc [4m0.282488816s]"
```
### Additional context
Only tested with intel iGPU.

with `sudo nsenter -ae -S follow -G follow -t $(systemctl show --property MainPID --value photoprism.service) bash` I can see that in the photoprism environment `/dev/dri/renderD128`  is not found.

### Notify maintainers

@Stunkymonkey

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240910.1355a0c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
 ```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347056
