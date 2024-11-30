From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio fails to record with lossless audio codecs.
Date: Sat, 30 Nov 2024 14:50:15 +0000
Message-ID: <360452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360452
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When trying to record OBS crashes. With the error "Failed to open AAC codec: Invalid argument"

The console output shows the true error:

> [flac @ 0x3401fb00] The encoder bitrate is negative.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Start obs-studio
2. Configure flac for the audio codec during recording.
3. Press record.

## Expected behavior

It records without crashing.

## Screenshots

```
info: ---------------------------------
info: [x264 encoder: 'advanced_video_recording'] preset: ultrafast
info: [x264 encoder: 'advanced_video_recording'] settings:
	rate_control: CRF
	bitrate:      0
	buffer size:  0
	crf:          1
	fps_num:      60
	fps_den:      1
	width:        2560
	height:       1440
	keyint:       1200

info: ---------------------------------
info: [FFmpeg flac encoder: 'Track1'] bitrate: 0, channels: 2, channel_layout: stereo

[flac @ 0x3401fb00] The encoder bitrate is negative.
warning: [FFmpeg flac encoder: 'Track1'] Failed to open AAC codec: Invalid argument
warning: virtual void QtWaylandClient::QWaylandTextInputv3::zwp_text_input_v3_leave(wl_surface*) Got leave event for surface 0x0 focused surface 0x35e7aba0
```

## Additional context

This apparently is caused by an extra check added in ffmpeg 7.1 that catches a "bug" in OBS.

One option would be to downgrade ffmpeg. ffmpeg 6 is packaged in nixpkgs but IDK if it would cause other issues.

However there is a [non-released patch upstream](https://github.com/obsproject/obs-studio/pull/11510). I applied it locally and it seems to work:

```
url = "https://github.com/obsproject/obs-studio/commit/2f2d9b00f0ed1c3e650dd23347ce6a73f589a3e2.patch";
hash = "sha256-wiF3nolBpZKp7LR7NloNfJ+v4Uq/nBgwCVoKZX+VEMA=";
```

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 25.05 (Warbler), 25.05beta712559.4633a7c72337`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


## Notify maintainers

@jb55 @MP2E 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360452
