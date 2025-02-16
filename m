From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Nvidia] obs-studio: nvenc not working
Date: Sun, 16 Feb 2025 21:31:18 +0000
Message-ID: <382666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382666
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After update to obs 31.0.1, nvenc missing in video encoder menu.

### Steps to reproduce

1: Update to 31.0.1
2: Launch obs
3: nvenc encoder missing

### Expected behaviour

nvenc encoder working

### Screenshots

_No response_

### Relevant log output

obs log
```console
❯  obs
debug: Found portal inhibitor
debug: Attempted path: /nix/store/bffdrpr19f36z4zr6q0idk075fy996aw-obs-studio-31.0.1/bin/../share/obs/obs-studio/locale/en-US.ini
debug: Attempted path: /nix/store/bffdrpr19f36z4zr6q0idk075fy996aw-obs-studio-31.0.1/bin/../share/obs/obs-studio/themes
debug: Attempted path: /nix/store/bffdrpr19f36z4zr6q0idk075fy996aw-obs-studio-31.0.1/bin/../share/obs/obs-studio/themes/
warning: Get on org.freedesktop.portal.Settings returned an invalid reply
info: Platform: Wayland
info: CPU Name: AMD Ryzen 9 5900X 12-Core Processor
info: CPU Speed: 4750.200MHz
info: Physical Cores: 12, Logical Cores: 24
info: Physical Memory: 64207MB Total, 35475MB Free
info: Kernel Version: Linux 6.13.2-Veil
info: Distribution: NixOS "25.05"
info: Desktop Environment: KDE (KDE)
info: Session Type: wayland
info: Qt Version: 6.8.2 (runtime), 6.8.2 (compiled)
info: Portable mode: false
info: OBS 31.0.1 (linux)
info: ---------------------------------
info: ---------------------------------
info: audio settings reset:
	samples per sec: 48000
	speakers:        2
	max buffering:   960 milliseconds
	buffering type:  dynamically increasing
info: ---------------------------------
info: Initializing OpenGL...
info: Using EGL/Wayland
info: Initialized EGL 1.5
info: Loading up OpenGL on adapter NVIDIA Corporation NVIDIA GeForce RTX 3090/PCIe/SSE2
info: OpenGL loaded successfully, version 3.3.0 NVIDIA 570.86.16, shading language 3.30 NVIDIA via Cg compiler
info: ---------------------------------
info: video settings reset:
	base resolution:   2560x1440
	output resolution: 2560x1440
	downscale filter:  Bicubic
	fps:               60/1
	format:            NV12
	YUV mode:          Rec. 709/Partial
info: NV12 texture support enabled
info: P010 texture support not available
info: Audio monitoring device:
	name: Default
	id: default
info: ---------------------------------
warning: Failed to load 'en-US' text for module: 'decklink-captions.so'
warning: Failed to load 'en-US' text for module: 'decklink-output-ui.so'
libDeckLinkAPI.so: cannot open shared object file: No such file or directory
warning: A DeckLink iterator could not be created.  The DeckLink drivers may not be installed
warning: Failed to initialize module 'decklink.so'
info: [pipewire] Available capture sources:
info: [pipewire]     - Monitor source
info: [pipewire]     - Window source
warning: v4l2loopback not installed, virtual camera not registered
info: VAAPI: API version 1.22
info: FFmpeg VAAPI H264 encoding not supported
info: FFmpeg VAAPI AV1 encoding supported
info: FFmpeg VAAPI HEVC encoding not supported
warning: [NVENC] Test process failed: nvenc_lib
info: NVENC not supported
warning: Failed to initialize module 'obs-nvenc.so'
info: [obs-websocket] [obs_module_load] you can haz websockets (Version: 5.5.4 | RPC Version: 1)
info: [obs-websocket] [obs_module_load] Qt version (compile-time): 6.8.2 | Qt version (run-time): 6.8.2
info: [obs-websocket] [obs_module_load] Linked ASIO Version: 102400
warning: DEPRECATION: obs_frontend_get_global_config is deprecated. Read from global or user configuration explicitly instead.
info: [obs-websocket] [obs_module_load] Module loaded.
info: [vlc-video]: VLC 3.0.21 Vetinari found, VLC video source enabled
info: [input-overlay] Loading v5.0.6- () build time 1980.01.01 00:00
warning: DEPRECATION: obs_frontend_get_global_config is deprecated. Read from global or user configuration explicitly instead.
info: [input-overlay] Initializing SDL2 for gamepad input (compile-time: 2.30.11, run-time:  2.30.11)
warning: Failed to load 'en-US' text for module: 'linux-pipewire-audio.so'
info: [linux-vkcapture] plugin loaded successfully (version 1.5.1)
info: [obs-gstreamer] build: 0.4.1, gst-runtime: 1.24.10
info: ---------------------------------
info:   Loaded Modules:
info:     obs-webkitgtk.so
info:     obs-gstreamer.so
info:     linux-vkcapture.so
info:     linux-pipewire-audio.so
info:     input-overlay.so
info:     vlc-video.so
info:     text-freetype2.so
info:     rtmp-services.so
info:     obs-x264.so
info:     obs-websocket.so
info:     obs-webrtc.so
info:     obs-vst.so
info:     obs-transitions.so
info:     obs-qsv11.so
info:     obs-outputs.so
info:     obs-libfdk.so
info:     obs-filters.so
info:     obs-ffmpeg.so
info:     linux-v4l2.so
info:     linux-pulseaudio.so
info:     linux-pipewire.so
info:     linux-jack.so
info:     linux-capture.so
info:     linux-alsa.so
info:     image-source.so
info:     frontend-tools.so
info:     decklink-output-ui.so
info:     decklink-captions.so
info: ---------------------------------
info: ---------------------------------
info: Available Encoders:
info:   Video Encoders:
info: 	- ffmpeg_svt_av1 (SVT-AV1)
info: 	- ffmpeg_aom_av1 (AOM AV1)
info: 	- av1_ffmpeg_vaapi_tex (FFmpeg VAAPI AV1)
info: 	- obs_x264 (x264)
info:   Audio Encoders:
info: 	- ffmpeg_aac (FFmpeg AAC)
info: 	- ffmpeg_opus (FFmpeg Opus)
info: 	- ffmpeg_pcm_s16le (FFmpeg PCM (16-bit))
info: 	- ffmpeg_pcm_s24le (FFmpeg PCM (24-bit))
info: 	- ffmpeg_pcm_f32le (FFmpeg PCM (32-bit float))
info: 	- ffmpeg_alac (FFmpeg ALAC (24-bit))
info: 	- ffmpeg_flac (FFmpeg FLAC (16-bit))
info: 	- libfdk_aac (libfdk AAC)
info: ==== Startup complete ===============================================
error: Encoder ID 'jim_nvenc' not found
warning: QObject::connect: No such slot io_settings_dialog::RefreshUi()
warning: QObject::connect:  (receiver name: 'io_config_dialog')
info: All scene data cleared
info: ------------------------------------------------
warning: [input-overlay] Wayland is not supported by libuiohook. Keyboard an mouse hook will not work.

info: pulse-input: Server name: 'PulseAudio (on PipeWire 1.2.7) 15.0.0'
info: pulse-input: Audio format: s16le, 48000 Hz, 2 channels
info: pulse-input: Started recording from 'alsa_output.usb-SteelSeries_Arctis_Pro_Wireless-00.stereo-game.monitor' (default)
info: [Loaded global audio device]: 'Desktop Audio'
info: pulse-input: Server name: 'PulseAudio (on PipeWire 1.2.7) 15.0.0'
info: pulse-input: Audio format: float32le, 48000 Hz, 2 channels
info: pulse-input: Started recording from 'effect_output.rnnoise'
info: [Loaded global audio device]: 'Mic/Aux'
info: [pipewire] Created stream 0x3c1ddc30
info: PipeWire initialized
info: PipeWire initialized
error: ext_screencopy_manager_v1 not available
info: PipeWire initialized
error: ext_screencopy_manager_v1 not available
info: [pipewire] Created app capture sink 144 with 2 channels and position FL,FR
info: Switched to scene 'Scene'
info: ------------------------------------------------
info: Loaded scenes:
info: - scene 'Scene':
info:     - source: 'Monitor 1' (pipewire-screen-capture-source)
info:     - source: 'Monitor 2' (pipewire-screen-capture-source)
info:     - source: 'Application Audio Capture (PipeWire)' (pipewire_audio_application_capture)
info:     - source: 'Game Capture' (vkcapture-source)
info:     - source: 'Screen Capture (PipeWire)' (pipewire-screen-capture-source)
info:     - source: 'Game Capture 2' (vkcapture-source)
info: ------------------------------------------------
info: [pipewire] 0x3c1ddc30 Got format: rate 48000 - channels 2 - format 8
info: adding 21 milliseconds of audio buffering, total audio buffering is now 21 milliseconds (source: Application Audio Capture (PipeWire))

info: [pipewire] Screencast session created
info: [pipewire] Screencast session created
info: [pipewire] Screencast session created
info: [pipewire] Asking for monitor and window
info: [pipewire] Asking for monitor and window
info: [pipewire] Asking for monitor and window
info: [pipewire] source selected, setting up screencast
info: [pipewire] Server version: 1.2.7
info: [pipewire] Library version: 1.2.7
info: [pipewire] Header version: 1.2.7
info: [pipewire] Created stream 0x3c8fe810
info: [pipewire] Stream 0x3c8fe810 state: "connecting" (error: none)
info: [pipewire] Playing stream 0x3c8fe810
info: [pipewire] Stream 0x3c8fe810 state: "paused" (error: none)
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x0
info: [pipewire]     Size: 2560x1440
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x300000000606014
info: [pipewire]     Size: 2560x1440
info: [pipewire]     Framerate: 0/1
info: [pipewire] Stream 0x3c8fe810 state: "streaming" (error: none)
info: [pipewire] source selected, setting up screencast
info: [pipewire] Server version: 1.2.7
info: [pipewire] Library version: 1.2.7
info: [pipewire] Header version: 1.2.7
info: [pipewire] Created stream 0x3c938670
info: [pipewire] Stream 0x3c938670 state: "connecting" (error: none)
info: [pipewire] Playing stream 0x3c938670
info: [pipewire] Stream 0x3c938670 state: "paused" (error: none)
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x0
info: [pipewire]     Size: 2560x1440
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x300000000606014
info: [pipewire]     Size: 2560x1440
info: [pipewire]     Framerate: 0/1
info: [pipewire] Stream 0x3c938670 state: "streaming" (error: none)
info: [pipewire] source selected, setting up screencast
info: [pipewire] Server version: 1.2.7
info: [pipewire] Library version: 1.2.7
info: [pipewire] Header version: 1.2.7
info: [pipewire] Created stream 0x3c967620
info: [pipewire] Stream 0x3c967620 state: "connecting" (error: none)
info: [pipewire] Playing stream 0x3c967620
info: [pipewire] Stream 0x3c967620 state: "paused" (error: none)
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x0
info: [pipewire]     Size: 2560x1440
info: [pipewire]     Framerate: 0/1
info: [pipewire] Negotiated format:
info: [pipewire]     Format: 12 (Spa:Enum:VideoFormat:BGRA)
info: [pipewire]     Modifier: 0x300000000606014
info: [pipewire]     Size: 2560x1440
info: [pipewire]     Framerate: 0/1
info: [pipewire] Stream 0x3c967620 state: "streaming" (error: none)
warning: Get on org.freedesktop.portal.Settings returned an invalid reply
warning: Get on org.freedesktop.portal.Settings returned an invalid reply
error: Encoder ID 'jim_nvenc' not found
info: Settings changed (outputs)
info: ------------------------------------------------
```
### Additional context

Previous generation with obs 30.2.3 working as intended.

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2-Veil, NixOS, 25.05 (Warbler), 25.05.20250216.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, Nix alternative) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/syx6y7wqhg6iy2mi5lfqzp8kipdh13lw-lix-2.91.1/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6fcdbc76fphb1pvf7j8sw2vllc6hbqz6-source`

### Notify maintainers

@jb55 @materusPL @fpletz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/382666
