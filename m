From: "wspyams" <wspyams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-vkcapture: fails to launch on x86_64-linux
Date: Sun, 09 Feb 2025 01:37:15 +0000
Message-ID: <380512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380512
X-GitHub-Login: wspyams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Upon installation of `obs-studio-plugins.obs-vkcapture`, OBS does not seem to be initializing correctly

### Steps to reproduce

1. Install the package: `(pkgs.wrapOBS { plugins = [ pkgs.obs-studio-plugins.obs-vkcapture ]; })`
2. Attempt to run OBS Studio
3. Acknowledge that it doesn't run

### Expected behaviour

OBS Studio should open and allow for Game Capture via obs-vkcapture

### Screenshots

_No response_

### Relevant log output

```console
20:32:54.848: Platform: Wayland
20:32:54.848: CPU Name: AMD Ryzen 9 5950X 16-Core Processor
20:32:54.848: CPU Speed: 3999.495MHz
20:32:54.849: Physical Cores: 16, Logical Cores: 32
20:32:54.849: Physical Memory: 32003MB Total, 3718MB Free
20:32:54.849: Kernel Version: Linux 6.13.1-zen1
20:32:54.849: Distribution: NixOS "25.05"
20:32:54.849: Desktop Environment: Hyprland (Hyprland)
20:32:54.849: Session Type: wayland
20:32:54.851: Qt Version: 6.8.2 (runtime), 6.8.2 (compiled)
20:32:54.851: Portable mode: false
20:32:54.873: OBS 30.2.3 (linux)
20:32:54.873: ---------------------------------
20:32:54.873: ---------------------------------
20:32:54.873: audio settings reset:
20:32:54.873: 	samples per sec: 48000
20:32:54.873: 	speakers:        2
20:32:54.873: 	max buffering:   960 milliseconds
20:32:54.873: 	buffering type:  dynamically increasing
20:32:54.877: ---------------------------------
20:32:54.877: Initializing OpenGL...
20:32:54.877: Using EGL/Wayland
20:32:54.929: Initialized EGL 1.5
20:32:55.002: Loading up OpenGL on adapter NVIDIA Corporation NVIDIA GeForce RTX 3080/PCIe/SSE2
20:32:55.002: OpenGL loaded successfully, version 3.3.0 NVIDIA 570.86.16, shading language 3.30 NVIDIA via Cg compiler
20:32:55.023: ---------------------------------
20:32:55.023: video settings reset:
20:32:55.023: 	base resolution:   1920x1080
20:32:55.023: 	output resolution: 1280x720
20:32:55.023: 	downscale filter:  Bicubic
20:32:55.023: 	fps:               30/1
20:32:55.023: 	format:            NV12
20:32:55.023: 	YUV mode:          Rec. 709/Partial
20:32:55.023: NV12 texture support enabled
20:32:55.023: P010 texture support not available
20:32:55.024: Audio monitoring device:
20:32:55.024: 	name: Default
20:32:55.024: 	id: default
20:32:55.024: ---------------------------------
20:32:55.030: Failed to load 'en-US' text for module: 'decklink-captions.so'
20:32:55.037: Failed to load 'en-US' text for module: 'decklink-output-ui.so'
20:32:55.043: A DeckLink iterator could not be created.  The DeckLink drivers may not be installed
20:32:55.043: Failed to initialize module 'decklink.so'
20:32:55.231: [pipewire] Available capture sources:
20:32:55.231: [pipewire]     - Monitor source
20:32:55.231: [pipewire]     - Window source
20:32:55.254: [obs-browser]: Version 2.23.6
20:32:55.254: [obs-browser]: CEF Version 121.0.6167.184 (runtime), 121.3.13+g5c4a81b+chromium-121.0.6167.184 (compiled)
20:32:55.272: NVENC supported
20:32:55.380: VAAPI: API version 1.22
20:32:55.442: FFmpeg VAAPI H264 encoding not supported
20:32:55.584: FFmpeg VAAPI AV1 encoding supported
20:32:55.718: FFmpeg VAAPI HEVC encoding not supported
20:32:56.210: [obs-websocket] [obs_module_load] you can haz websockets (Version: 5.5.2 | RPC Version: 1)
20:32:56.210: [obs-websocket] [obs_module_load] Qt version (compile-time): 6.8.2 | Qt version (run-time): 6.8.2
20:32:56.210: [obs-websocket] [obs_module_load] Linked ASIO Version: 102400
20:32:56.210: [obs-websocket] [Config::Load] Existing configuration not found, using defaults.
20:32:56.210: [obs-websocket] [Config::Load] (FirstLoad) Generating new server password.
20:32:56.214: [obs-websocket] [obs_module_load] Module loaded.
20:32:56.248: [vlc-video]: VLC 3.0.21 Vetinari found, VLC video source enabled
20:32:56.257: [linux-vkcapture] plugin loaded successfully (version 1.5.1)
20:32:56.257: ---------------------------------
20:32:56.257:   Loaded Modules:
20:32:56.257:     linux-vkcapture.so
20:32:56.257:     vlc-video.so
20:32:56.257:     text-freetype2.so
20:32:56.257:     rtmp-services.so
20:32:56.257:     obs-x264.so
20:32:56.257:     obs-websocket.so
20:32:56.257:     obs-webrtc.so
20:32:56.257:     obs-vst.so
20:32:56.257:     obs-transitions.so
20:32:56.257:     obs-qsv11.so
20:32:56.257:     obs-outputs.so
20:32:56.257:     obs-libfdk.so
20:32:56.257:     obs-filters.so
20:32:56.257:     obs-ffmpeg.so
20:32:56.257:     obs-browser.so
20:32:56.257:     linux-v4l2.so
20:32:56.257:     linux-pulseaudio.so
20:32:56.257:     linux-pipewire.so
20:32:56.257:     linux-jack.so
20:32:56.257:     linux-capture.so
20:32:56.257:     linux-alsa.so
20:32:56.257:     image-source.so
20:32:56.257:     frontend-tools.so
20:32:56.257:     decklink-output-ui.so
20:32:56.257:     decklink-captions.so
20:32:56.257: ---------------------------------
20:32:56.257: ---------------------------------
20:32:56.257: Available Encoders:
20:32:56.257:   Video Encoders:
20:32:56.257: 	- ffmpeg_svt_av1 (SVT-AV1)
20:32:56.257: 	- ffmpeg_aom_av1 (AOM AV1)
20:32:56.257: 	- jim_nvenc (NVIDIA NVENC H.264)
20:32:56.257: 	- jim_hevc_nvenc (NVIDIA NVENC HEVC)
20:32:56.257: 	- jim_av1_nvenc (NVIDIA NVENC AV1)
20:32:56.257: 	- av1_ffmpeg_vaapi_tex (FFmpeg VAAPI AV1)
20:32:56.257: 	- obs_x264 (x264)
20:32:56.257:   Audio Encoders:
20:32:56.257: 	- ffmpeg_aac (FFmpeg AAC)
20:32:56.257: 	- ffmpeg_opus (FFmpeg Opus)
20:32:56.257: 	- ffmpeg_pcm_s16le (FFmpeg PCM (16-bit))
20:32:56.257: 	- ffmpeg_pcm_s24le (FFmpeg PCM (24-bit))
20:32:56.257: 	- ffmpeg_pcm_f32le (FFmpeg PCM (32-bit float))
20:32:56.257: 	- ffmpeg_alac (FFmpeg ALAC (24-bit))
20:32:56.257: 	- ffmpeg_flac (FFmpeg FLAC (16-bit))
20:32:56.257: 	- libfdk_aac (libfdk AAC)
20:32:56.257: ==== Startup complete ===============================================
20:32:56.261: No scene file found, creating default scene
20:32:56.304: All scene data cleared
20:32:56.304: ------------------------------------------------
20:32:56.323: [rtmp-services plugin] Successfully updated file 'services.json' (version 265)
20:32:56.323: [rtmp-services plugin] Successfully updated package (version 265)
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

@AtilaSaraiva
@PedroHLC
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380512
