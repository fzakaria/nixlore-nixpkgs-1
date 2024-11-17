From: "korrat" <korrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OBS Studio fails to use lossless audio
Date: Sun, 17 Nov 2024 10:30:56 +0000
Message-ID: <356683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356683
X-GitHub-Login: korrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When trying to use lossless audio with OBS through ffmpeg, an error message pops up "Failed to open AAC codec: Invalid argument". Checking the logs seems to point to the ffmpeg settings for the audio encoder.

Following the error message revealed https://github.com/obsproject/obs-studio/issues/11504, which seems to point to an added check in ffmpeg 7.1 as the likely culprit. However, that issue also notes that ffmpeg 7.1 is not (yet) supported by OBS.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Configure OBS for lossless audio capture through ffmpeg (e.g., `FFmpeg PCM (32 Bit Float)`).
2. Click "Start recording"
3. Error message appears

## Expected behavior

OBS records lossless audio through a supported ffmpeg version.

## Additional context

I haven't been able to verify which version of ffmpeg OBS was actually linked against. The nix expression seems to use `ffmpeg` which is version `7.1` in my current checkout.

There are possible fixes for ffmpeg 7.1 support in https://github.com/obsproject/obs-studio/pull/11510 and https://github.com/obsproject/obs-studio/pull/11511.

## Metadata
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.11.5, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `not found`
```
## Notify maintainers

@jb55 @materusPL @fpletz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356683
