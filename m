From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sun, 17 Aug 2025 13:06:37 +0000
Message-ID: <369574.c3194375861@nixpkgs.nixlore.dev>
In-Reply-To: <369574@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#issuecomment-3194375861
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/gpu-screen-recorder.nix#L37 gpu-screen-recorder package was updated but this wasn't. gpu-screen-recorder needed cap_sys_nice before, but it should no longer have that (it should have been removed when gsr-dbus-server was removed).

1: Removed `security.wrappers."gpu-screen-recorder`. Do root ownership still required?
2: Added bash to `buildinputs`. Without `bash`, it's still complain about missing `/bin/sh`:

Patch
```shell
diff --git a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
index 68539fffa99a..cf3a5e9159ef 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder-ui/package.nix
@@ -21,6 +21,7 @@
   wayland-scanner,
   wrapperDir ? "/run/wrappers/bin",
   gitUpdater,
+  bash,
 }:
 
 stdenv.mkDerivation rec {
@@ -62,6 +63,7 @@ stdenv.mkDerivation rec {
     libdrm
     wayland
     wayland-scanner
+    bash
   ];
 
   mesonFlags = [

``` ##
`systemctl` output
```shell
 systemctl --user status gpu-screen-recorder-ui.service
● gpu-screen-recorder-ui.service - GPU Screen Recorder UI Service
     Loaded: loaded (/etc/systemd/user/gpu-screen-recorder-ui.service; enabled; preset: ignored)
    Drop-In: /nix/store/00b7nwlgr0qxhjia8hv7zdlpsi7p8l5q-user-units/gpu-screen-recorder-ui.service.d
             └─overrides.conf
     Active: active (running) since Sun 2025-08-17 15:48:08 +03; 5min ago
 Invocation: 06d8199bc0d64457ab00ed6730b957cf
   Main PID: 231175 (.gsr-ui-wrapped)
      Tasks: 11 (limit: 76913)
     Memory: 417.8M (peak: 421.3M)
        CPU: 44.019s
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/gpu-screen-recorder-ui.service
             ├─231175 /nix/store/30x1hg98r3nh8b2ypba8wc02g6m9cqhk-gpu-screen-recorder-ui-1.6.1/bin/gsr-ui launch-daemon
             ├─231229 /nix/store/30x1hg98r3nh8b2ypba8wc02g6m9cqhk-gpu-screen-recorder-ui-1.6.1/bin/gsr-global-hotkeys --all
             └─232447 /nix/store/f8glvxqapbf65rx04pzqbmkxmnbaxvr1-gpu-screen-recorder-5.6.5/bin/.wrapped/gpu-screen-recorder -w portal -c mp4 -ac opus -cursor yes -cr lim>

Aug 17 15:48:54 Nix gsr-ui[232447]: gsr info: pipewire:    Framerate: 0/1
Aug 17 15:48:54 Nix gsr-ui[232447]: gsr info: pipewire: negotiated format:
Aug 17 15:48:54 Nix gsr-ui[232447]: gsr info: pipewire:    Format: 8 (Spa:Enum:VideoFormat:BGRx)
Aug 17 15:48:54 Nix gsr-ui[232447]: gsr info: pipewire:    Modifier: 0x300000000606014
Aug 17 15:48:54 Nix gsr-ui[232447]: gsr info: pipewire:    Size: 2560x1440
Aug 17 15:48:54 Nix gsr-ui[232447]: gsr info: pipewire:    Framerate: 0/1
Aug 17 15:48:54 Nix gsr-ui[232447]: gsr info: pipewire: stream 0x1b0d4fe0 previous state: "paused", new state: "streaming" (error: none)
Aug 17 15:48:54 Nix gsr-ui[232447]: gsr info: gsr_capture_portal_start: pipewire negotiation finished
Aug 17 15:48:55 Nix gsr-ui[232447]: gsr info: using h264 encoder because a codec was not specified
Aug 17 15:48:55 Nix gsr-ui[232447]: [h264_nvenc @ 0x1b8900c0] ignoring invalid SAR: 0/0
```
Portals are working, and region selection also appeared.
Fonts kinda ugly tho.. Maybe we can add option to change font in app. I'll take are look.
