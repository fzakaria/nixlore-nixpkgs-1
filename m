From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Wed, 29 May 2024 00:08:15 +0000
Message-ID: <315127.c2136293983@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2136293983
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They have versions in their names for some reason

I tab-completed their actual binary names in Nushell, and tried to use them to run glxinfo--no go on either:
```console
~/nixgl-test via ❄️  impure (nix-shell-env) took 2s 
nu ❯ nixGLNvidia-550.67 glxinfo
name of display: :1
Error: couldn't find RGB GLX visual or fbconfig


~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ nixGLNvidiaBumblebee-550.67 glxinfo
[  260.574180] [ERROR]The Bumblebee daemon has not been started yet or the socket path /var/run/bumblebee.socket was incorrect.
[  260.574194] [ERROR]Could not connect to bumblebee daemon - is it running?
```
> at least OpenGL is solved (hopefully)

It sure looks like it is. OBS (installed via home-manager) has been acting up as of late:

Looong (click me to expand)
```console
~ via 🐍 v3.10.12 
bsh ❯ obs
Gtk-Message: 17:31:40.259: Failed to load module "canberra-gtk-module"
Gtk-Message: 17:31:40.260: Failed to load module "canberra-gtk-module"
debug: Found portal inhibitor
debug: Attempted path: share/obs/obs-studio/locale/en-US.ini
debug: Attempted path: /nix/store/abrl547vi7bjyw7rqsq83m6jp922889j-obs-studio-30.1.2/share/obs/obs-studio/locale/en-US.ini
debug: Attempted path: share/obs/obs-studio/locale.ini
debug: Attempted path: /nix/store/abrl547vi7bjyw7rqsq83m6jp922889j-obs-studio-30.1.2/share/obs/obs-studio/locale.ini
debug: Attempted path: share/obs/obs-studio/themes
debug: Attempted path: /nix/store/abrl547vi7bjyw7rqsq83m6jp922889j-obs-studio-30.1.2/share/obs/obs-studio/themes
debug: Attempted path: share/obs/obs-studio/themes/Yami.qss
debug: Attempted path: /nix/store/abrl547vi7bjyw7rqsq83m6jp922889j-obs-studio-30.1.2/share/obs/obs-studio/themes/Yami.qss
info: Using EGL/X11
info: CPU Name: Intel(R) Core(TM) i7-10750H CPU @ 2.60GHz
info: CPU Speed: 4786.089MHz
info: Physical Cores: 6, Logical Cores: 12
info: Physical Memory: 15862MB Total, 9189MB Free
info: Kernel Version: Linux 6.8.0-76060800daily20240311-generic
info: Distribution: "Pop!_OS" "22.04"
info: Desktop Environment: pop:GNOME (pop)
info: Session Type: x11
info: Window System: X11.0, Vendor: The X.Org Foundation, Version: 1.21.1
info: Qt Version: 6.7.1 (runtime), 6.7.1 (compiled)
info: Portable mode: false
info: OBS 30.1.2 (linux)
info: ---------------------------------
info: ---------------------------------
info: audio settings reset:
	samples per sec: 48000
	speakers:        2
	max buffering:   960 milliseconds
	buffering type:  dynamically increasing
info: ---------------------------------
info: Initializing OpenGL...
error: Failed to get EGL display using eglGetDisplay
error: Failed to create context!
error: device_create (GL) failed
error: Failed to initialize video.  Your GPU may not be supported, or your graphics drivers may need to be updated.
info: Freeing OBS context data
info: == Profiler Results =============================
info: run_program_init: 2450.93 ms
info:  ┣OBSApp::AppInit: 7.069 ms
info:  ┃ ┗OBSApp::InitLocale: 2.713 ms
info:  ┗OBSApp::OBSInit: 74.403 ms
info:    ┣obs_startup: 2.032 ms
info:    ┗OBSBasic::OBSInit: 22.191 ms
info:      ┣OBSBasic::InitBasicConfig: 0.086 ms
info:      ┣OBSBasic::ResetAudio: 0.168 ms
info:      ┗OBSBasic::ResetVideo: 20.754 ms
info:        ┗obs_init_graphics: 20.75 ms
info: obs_hotkey_thread(25 ms): min=0.044 ms, median=0.131 ms, max=3.255 ms, 99th percentile=3.255 ms, 100% below 25 ms
info: audio_thread(Audio): min=0.004 ms, median=0.009 ms, max=0.035 ms, 99th percentile=0.035 ms
info: =================================================
info: == Profiler Time Between Calls ==================
info: obs_hotkey_thread(25 ms): min=25.11 ms, median=25.23 ms, max=28.324 ms, 85.2273% within ±2% of 25 ms (0% lower, 14.7727% higher)
info: =================================================
info: Number of memory leaks: 574
```
but when I launch it with a NixGL wrapper, it works OK:

Reeeally loooong (click me to expand)
```console
~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ nixGLMesa obs
Gtk-Message: 17:35:52.142: Failed to load module "canberra-gtk-module"
Gtk-Message: 17:35:52.143: Failed to load module "canberra-gtk-module"
debug: Found portal inhibitor
debug: Attempted path: share/obs/obs-studio/locale/en-US.ini
debug: Attempted path: /nix/store/abrl547vi7bjyw7rqsq83m6jp922889j-obs-studio-30.1.2/share/obs/obs-studio/locale/en-US.ini
debug: Attempted path: share/obs/obs-studio/locale.ini
debug: Attempted path: /nix/store/abrl547vi7bjyw7rqsq83m6jp922889j-obs-studio-30.1.2/share/obs/obs-studio/locale.ini
debug: Attempted path: share/obs/obs-studio/themes
debug: Attempted path: /nix/store/abrl547vi7bjyw7rqsq83m6jp922889j-obs-studio-30.1.2/share/obs/obs-studio/themes
debug: Attempted path: share/obs/obs-studio/themes/Yami.qss
debug: Attempted path: /nix/store/abrl547vi7bjyw7rqsq83m6jp922889j-obs-studio-30.1.2/share/obs/obs-studio/themes/Yami.qss
info: Using EGL/X11
info: CPU Name: Intel(R) Core(TM) i7-10750H CPU @ 2.60GHz
info: CPU Speed: 4623.146MHz
info: Physical Cores: 6, Logical Cores: 12
info: Physical Memory: 15862MB Total, 9015MB Free
info: Kernel Version: Linux 6.8.0-76060800daily20240311-generic
info: Distribution: "Pop!_OS" "22.04"
info: Desktop Environment: Unity (pop)
info: Session Type: x11
info: Window System: X11.0, Vendor: The X.Org Foundation, Version: 1.21.1
info: Qt Version: 6.7.1 (runtime), 6.7.1 (compiled)
info: Portable mode: false
info: OBS 30.1.2 (linux)
info: ---------------------------------
info: ---------------------------------
info: audio settings reset:
        samples per sec: 48000
        speakers:        2
        max buffering:   960 milliseconds
        buffering type:  dynamically increasing
info: ---------------------------------
info: Initializing OpenGL...
info: Loading up OpenGL on adapter Intel Mesa Intel(R) UHD Graphics (CML GT2)
info: OpenGL loaded successfully, version 4.6 (Core Profile) Mesa 24.0.7, shading language 4.60
info: ---------------------------------
info: video settings reset:
        base resolution:   1920x1080
        output resolution: 1920x1080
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
warning: No AJA devices found, skipping loading AJA UI plugin
warning: Failed to initialize module 'aja-output-ui.so'
warning: No AJA devices found, skipping loading AJA plugin
warning: Failed to initialize module 'aja.so'
warning: Failed to load 'en-US' text for module: 'decklink-captions.so'
warning: Failed to load 'en-US' text for module: 'decklink-output-ui.so'
libDeckLinkAPI.so: cannot open shared object file: No such file or directory
warning: A DeckLink iterator could not be created.  The DeckLink drivers may not be installed
warning: Failed to initialize module 'decklink.so'
info: [pipewire] Available captures:
info: [pipewire]     - Desktop capture
info: [pipewire]     - Window capture
warning: v4l2loopback not installed, virtual camera disabled
info: [obs-browser]: Version 2.23.4
info: [obs-browser]: CEF Version 121.0.6167.184 (runtime), 121.3.13+g5c4a81b+chromium-121.0.6167.184 (compiled)
error: os_dlopen(libnvidia-encode.so.1->libnvidia-encode.so.1): libnvidia-encode.so.1: cannot open shared object file: No such file or directory

error: VAAPI: Failed to initialize display in vaapi_device_h264_supported
error: VAAPI: Failed to initialize display in vaapi_device_h264_supported
info: FFmpeg VAAPI H264 encoding not supported
error: VAAPI: Failed to initialize display in vaapi_device_av1_supported
error: VAAPI: Failed to initialize display in vaapi_device_av1_supported
info: FFmpeg VAAPI AV1 encoding not supported
error: VAAPI: Failed to initialize display in vaapi_device_hevc_supported
error: VAAPI: Failed to initialize display in vaapi_device_hevc_supported
info: FFmpeg VAAPI HEVC encoding not supported
info: [obs-websocket] [obs_module_load] you can haz websockets (Version: 5.4.2 | RPC Version: 1)
info: [obs-websocket] [obs_module_load] Qt version (compile-time): 6.7.1 | Qt version (run-time): 6.7.1
info: [obs-websocket] [obs_module_load] Linked ASIO Version: 102400
info: [obs-websocket] [obs_module_load] Module loaded.
info: [vlc-video]: VLC 3.0.20 Vetinari found, VLC video source enabled
info: ---------------------------------
info:   Loaded Modules:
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
info:     obs-browser.so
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
info: ==== Startup complete ===============================================
info: All scene data cleared
info: ------------------------------------------------
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/0g7r7krqiz6g3nb3651sfa5myd9gqkzf-alsa-lib-1.2.11/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
error: alsa-input: Failed to open 'default': No such device or address
info: pulse-am: Server name: 'PulseAudio (on PipeWire 1.0.3) 15.0.0'
info: pulse-am: Audio format: s32le, 48000 Hz, 2 channels
info: pulse-am: Started Monitoring in 'alsa_output.pci-0000_00_1f.3.analog-stereo'
info: Switched to scene 'Scene'
info: ------------------------------------------------
info: Loaded scenes:
info: - scene 'Scene':
info:     - source: 'Audio Capture Device (ALSA)' (alsa_input_capture)
info:         - monitoring: monitor and output
info: ------------------------------------------------
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/0g7r7krqiz6g3nb3651sfa5myd9gqkzf-alsa-lib-1.2.11/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
error: alsa-input: Failed to open 'default': No such device or address
info: ==== Shutting down ==================================================
info: pulse-am: Stopped Monitoring in 'alsa_output.pci-0000_00_1f.3.analog-stereo'
info: pulse-am: Got 0 packets with 0 frames
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pulse.so (/nix/store/0g7r7krqiz6g3nb3651sfa5myd9gqkzf-alsa-lib-1.2.11/lib/alsa-lib/libasound_module_pcm_pulse.so: cannot open shared object file: No such file or directory)
error: alsa-input: Failed to open '0': No such device or address
info: All scene data cleared
info: ------------------------------------------------
info: [obs-websocket] [obs_module_unload] Shutting down...
error: Tried to call obs_frontend_remove_event_callback with no callbacks!
info: [obs-websocket] [obs_module_unload] Finished shutting down.
info: [Scripting] Total detached callbacks: 0
info: Freeing OBS context data
info: == Profiler Results =============================
info: run_program_init: 1432.37 ms
info:  ┣OBSApp::AppInit: 3.43 ms
info:  ┃ ┗OBSApp::InitLocale: 0.571 ms
info:  ┗OBSApp::OBSInit: 1312.16 ms
info:    ┣obs_startup: 1.383 ms
info:    ┗OBSBasic::OBSInit: 1277.55 ms
info:      ┣OBSBasic::InitBasicConfig: 0.098 ms
info:      ┣OBSBasic::ResetAudio: 0.203 ms
info:      ┣OBSBasic::ResetVideo: 163.316 ms
info:      ┃ ┗obs_init_graphics: 160.218 ms
info:      ┃   ┗shader compilation: 39.19 ms
info:      ┣OBSBasic::InitOBSCallbacks: 0.004 ms
info:      ┣OBSBasic::InitHotkeys: 0.057 ms
info:      ┣obs_load_all_modules2: 1025.07 ms
info:      ┃ ┣obs_init_module(aja-output-ui.so): 0.68 ms
info:      ┃ ┣obs_init_module(aja.so): 0.542 ms
info:      ┃ ┣obs_init_module(decklink-captions.so): 0 ms
info:      ┃ ┣obs_init_module(decklink-output-ui.so): 0 ms
info:      ┃ ┣obs_init_module(decklink.so): 0.364 ms
info:      ┃ ┣obs_init_module(frontend-tools.so): 71.451 ms
info:      ┃ ┣obs_init_module(image-source.so): 0.008 ms
info:      ┃ ┣obs_init_module(linux-alsa.so): 0.002 ms
info:      ┃ ┣obs_init_module(linux-capture.so): 0.444 ms
info:      ┃ ┣obs_init_module(linux-jack.so): 0.002 ms
info:      ┃ ┣obs_init_module(linux-pipewire.so): 14.889 ms
info:      ┃ ┣obs_init_module(linux-pulseaudio.so): 0.008 ms
info:      ┃ ┣obs_init_module(linux-v4l2.so): 1.857 ms
info:      ┃ ┣obs_init_module(obs-browser.so): 0.083 ms
info:      ┃ ┣obs_init_module(obs-ffmpeg.so): 5.901 ms
info:      ┃ ┃ ┗nvenc_check: 0.719 ms
info:      ┃ ┣obs_init_module(obs-filters.so): 0.025 ms
info:      ┃ ┣obs_init_module(obs-libfdk.so): 0.001 ms
info:      ┃ ┣obs_init_module(obs-outputs.so): 0.004 ms
info:      ┃ ┣obs_init_module(obs-qsv11.so): 0.85 ms
info:      ┃ ┣obs_init_module(obs-transitions.so): 0.006 ms
info:      ┃ ┣obs_init_module(obs-vst.so): 0.003 ms
info:      ┃ ┣obs_init_module(obs-webrtc.so): 0.003 ms
info:      ┃ ┣obs_init_module(obs-websocket.so): 4.994 ms
info:      ┃ ┣obs_init_module(obs-x264.so): 0.001 ms
info:      ┃ ┣obs_init_module(rtmp-services.so): 1.582 ms
info:      ┃ ┣obs_init_module(text-freetype2.so): 0.013 ms
info:      ┃ ┗obs_init_module(vlc-video.so): 4.712 ms
info:      ┣OBSBasic::InitService: 1.361 ms
info:      ┣OBSBasic::ResetOutputs: 0.143 ms
info:      ┣OBSBasic::CreateHotkeys: 0.016 ms
info:      ┣OBSBasic::InitPrimitives: 0.041 ms
info:      ┗OBSBasic::Load: 33.629 ms
info: obs_hotkey_thread(25 ms): min=0.047 ms, median=0.285 ms, max=7.932 ms, 99th percentile=2.636 ms, 100% below 25 ms
info: audio_thread(Audio): min=0.004 ms, median=0.027 ms, max=1.736 ms, 99th percentile=0.167 ms
info: obs_graphics_thread(16.6667 ms): min=0.017 ms, median=0.337 ms, max=21.01 ms, 99th percentile=1.73 ms, 99.5951% below 16.667 ms
info:  ┣tick_sources: min=0 ms, median=0.006 ms, max=0.034 ms, 99th percentile=0.031 ms
info:  ┣output_frame: min=0.008 ms, median=0.07 ms, max=0.71 ms, 99th percentile=0.262 ms
info:  ┃ ┗gs_context(video->graphics): min=0.008 ms, median=0.069 ms, max=0.71 ms, 99th percentile=0.261 ms
info:  ┃   ┣render_video: min=0.005 ms, median=0.029 ms, max=0.074 ms, 99th percentile=0.07 ms
info:  ┃   ┃ ┗render_main_texture: min=0.004 ms, median=0.025 ms, max=0.064 ms, 99th percentile=0.063 ms
info:  ┃   ┗gs_flush: min=0.001 ms, median=0.041 ms, max=0.673 ms, 99th percentile=0.173 ms
info:  ┗render_displays: min=0.001 ms, median=0.199 ms, max=20.958 ms, 99th percentile=1.5 ms
info: =================================================
info: == Profiler Time Between Calls ==================
info: obs_hotkey_thread(25 ms): min=25.113 ms, median=25.419 ms, max=33.057 ms, 61.9048% within ±2% of 25 ms (0% lower, 38.0952% higher)
info: obs_graphics_thread(16.6667 ms): min=12.248 ms, median=16.667 ms, max=21.017 ms, 94.3089% within ±2% of 16.667 ms (2.84553% lower, 2.84553% higher)
info: =================================================
info: Number of memory leaks: 0
```... but now we're starting to get off-topic.

> Make sure alsa-utils is installed via apt.

It's already up-to-date:
```console
~ via 🐍 v3.10.12 took 2s 
bsh ❯ sudo apt install alsa-utils
[...]
alsa-utils is already the newest version (1.2.8-1pop1~1676755497~22.04~a0d6eed).
[...]
0 upgraded, 0 newly installed, 0 to remove and 0 not upgraded.
```
> When running alsamixer, do you get any errors? If not, what info do you see in the top left corner?

Not much:
![Screenshot from 2024-05-28 17-14-28](https://github.com/NixOS/nixpkgs/assets/74984624/bbfbf27c-addd-4c56-83b8-b730e2b5ba9e)
> Running sudo alsactl init and sudo alsactl store may fix it.

Nope. Even after rebooting, it's still crapping out the same error...

And, after editing my launcher script back, the game still launches and runs from the unadulterated AppImage at refresh rate with no graphical stutters to speak of that I can't blame on my M510's dongle sticking out just a quarter inch from an RF-interference-emitting slab of aluminum thanks to my external USB hub (which I used both for the extra ports and distance from said RF-interference-emitting slab of aluminum) just dying on me out of the blue--I went from happily using it, to a quick reboot, to "my keyboard isn't lighting up and I can't enter my encryption passphrase".

I'm just like...
# ლ(ಠ_ಠ ლ)
## WHAT IS HAPPENING?!
