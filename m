From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Screensharing on Wayland is broken with the latest `nixpkgs`
Date: Thu, 13 Jun 2024 07:01:32 +0000
Message-ID: <319500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319500
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Screen sharing on Wayland does not work in any app

### Steps To Reproduce

Steps to reproduce the behaviour:
1. Update to the latest commit
2. Try to screen share anywhere
3. See it fail

#### Webcord

```
[38389:0612/214214.534452:ERROR:screen_capture_portal_interface.cc(48)] Failed to request session: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
[38389:0612/214214.534467:ERROR:base_capturer_pipewire.cc(81)] ScreenCastPortal failed: 3
(node:38389) UnhandledPromiseRejectionWarning: Failed to get sources.
(Use `electron --trace-warnings ...` to show where the warning was created)
(node:38389) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 4)
```

#### OBS

```
error: obs-data.c: [obs_data_create_from_json] Failed reading json string (1): '[' or '{' expected near end of file
error: obs-data.c: [obs_data_create_from_json] Failed reading json string (1): '[' or '{' expected near end of file
info: User added source 'Video Capture Device (PipeWire) (BETA) 2' (pipewire-camera-source) to scene 'Scene'
info: [camera-portal] Selected resolution for ''
info: [camera-portal] Selected format for ''
info: [camera-portal] selected camera ''
```

### Expected behaviour

I expect screen sharing to work just fine

### Additional context

This is not caused by Hyprland or XDPH. I am using the Hyprland flake and had to downgrade `nixpkgs` to fix the issue.

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240607.051f920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/store/3dr5pyja36lvvrszhzffww1jwyrx6i09-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319500
