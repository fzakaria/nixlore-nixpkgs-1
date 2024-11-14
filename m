From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Thu, 14 Nov 2024 17:21:47 +0000
Message-ID: <316975.c2477002362@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2477002362
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh... it dies still even with telescope 👀
```
❯ nix run github:StardustXR/telescope
[SK info] Before init >>>
libEGL warning: egl: failed to create dri2 screen
LOG in xrCreateInstance: Instance created
        createInfo->applicationInfo.applicationName: Stardust XR
        createInfo->applicationInfo.applicationVersion: 1
        createInfo->applicationInfo.engineName: StereoKit
        createInfo->applicationInfo.engineVersion: 16384
        createInfo->applicationInfo.apiVersion: 1.1.38
        appinfo.detected.engine.name: (null)
        appinfo.detected.engine.version: 0.0.0
        quirks.disable_vulkan_format_depth_stencil: false
        quirks.no_validation_error_in_create_ref_space: true
        quirks.skip_end_session: false
        quirks.parallel_views: false

LOG in xrCreateInstance: Selected devices
        Head: 'WiVRn HMD'
        Eyes: '<none>'
        Left: 'WiVRn HMD left hand controller'
        Right: 'WiVRn HMD right hand controller'
        Gamepad: '<none>'
        Hand-Tracking Left: 'WiVRn HMD left hand controller'
        Hand-Tracking Right: 'WiVRn HMD right hand controller'
ERROR [ipc_compositor_get_reference_bounds_rect] ipc_call_compositor_get_reference_bounds_rect failed: XRT_ERROR_NOT_IMPLEMENTED [/nix/store/BFF96Z4FKNP9SY4RK6JN084IPWD8QYK4-source-patched/src/xrt/ipc/client/ipc_client_compositor.c:868]
ERROR [ipc_compositor_get_reference_bounds_rect] ipc_call_compositor_get_reference_bounds_rect failed: XRT_ERROR_NOT_IMPLEMENTED [/nix/store/BFF96Z4FKNP9SY4RK6JN084IPWD8QYK4-source-patched/src/xrt/ipc/client/ipc_client_compositor.c:868]
xkbcommon: ERROR: Unrecognized RMLVO option "terminate:ctrl_alt_bksp" was ignored
xkbcommon: ERROR: Unrecognized RMLVO option "caps:ctrl_modifier" was ignored
[src/main.rs:27:13] Args::parse() = Args {
    x: 0.0,
    y: 0.0,
    z: -0.5,
    yaw: None,
    command: [
        "hexagon_launcher",
    ],
}
Setting connection env var STARDUST_INSTANCE to stardust-0
Setting connection env var QT_QPA_PLATFORM to wayland
Setting connection env var SDL_VIDEODRIVER to wayland
Setting connection env var GDK_BACKEND to wayland
Setting connection env var MOZ_ENABLE_WAYLAND to 1
Setting connection env var WAYLAND_DISPLAY to wayland-1
Setting connection env var FLAT_WAYLAND_DISPLAY to wayland-0
Setting connection env var CLUTTER_BACKEND to wayland
Io error: Connection reset by peer (os error 104)
thread 'main' panicked at /build/source/src/server/mod.rs:713:39:
called `Result::unwrap()` on an `Err` value: Io(Os { code: 104, kind: ConnectionReset, message: "Connection reset by peer" })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Error: IO Error: Connection reset by peer (os error 104)

Location:
    src/main.rs:44:27
The application panicked (crashed).
Message:  called `Result::unwrap()` on an `Err` value: MessengerError { e: ReceiverDropped }
Location: hexagon_launcher/src/main.rs:47

Backtrace omitted. Run with RUST_BACKTRACE=1 environment variable to display it.
Run with RUST_BACKTRACE=full to include source snippets.
 2024-11-14T17:17:22.918Z INFO  xwayland_process > (EE) could not connect to wayland server
thread 'main' panicked at src/flatland.rs:43:37:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
/nix/store/g0455djm5pz6vb6zik744blzpaw6vi76-telescope/bin/telescope: line 8: 1536969 Segmentation fault      (core dumped) stardust-xr-server -d -o 1 -e "/nix/store/yvlc4yl3dhq1na7hv9qsykawsh48lacs-startup_script/bin/startup_script" "$@"
```
Log for wivrn from journalctl (I put it in a file because it's really long) [wivrn-with-telescope.log](https://github.com/user-attachments/files/17753919/wivrn-with-telescope.log)
