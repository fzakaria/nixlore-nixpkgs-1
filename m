From: "Garulf" <Garulf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sunshine: cannot load libcuda.so.1
Date: Sun, 21 Apr 2024 07:40:58 +0000
Message-ID: <305688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305688
X-GitHub-Login: Garulf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sunshine refuses to use hardware encoding.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start sunshine with nvidia graphics
2. sunshine fails to load nvenc encoder

### Expected behavior
Sunshine should load using hardware encoding

### Additional context
nix file:
```
{ config, pkgs, lib, ...}:

let
  cfg = config.services.sunshine;
in

with lib;

{
  options = {
    services.sunshine = {
      enable = mkEnableOption (mdDoc "Sunshine");
    };

  };

  config = mkIf cfg.enable {
    

    environment.systemPackages = with pkgs; [
      unstable.sunshine
    ];

    security.wrappers.sunshine = {
      owner = "root";
      group = "root";
      capabilities = "cap_sys_admin+p";
      source = "${pkgs.unstable.sunshine}/bin/sunshine";
    };

    systemd.user.services.sunshine = {
      description = "Sunshine is a Game stream host for Moonlight.";
      wantedBy = [ "graphical-session.target" ];
      serviceConfig = {
        Restart = "always";
        RestartSec = "5";
        ExecStart = "${config.security.wrapperDir}/sunshine";
      };
    };

    services.avahi.publish.userServices = true;

    boot.kernelModules = [ "uinput" ];
    services.udev.extraRules = ''
      KERNEL=="uinput", SUBSYSTEM=="misc", OPTIONS+="static_node=uinput", TAG+="uaccess"
    '';

  };
}
```

Sunshine log:
```
[2024:04:21:03:31:30]: Info: Configuring selected monitor (5) to stream
[2024:04:21:03:31:30]: Info: Streaming display: DP-4 with res 2560x1440 offset by 1440x560
[2024:04:21:03:31:30]: Info:
[2024:04:21:03:31:30]: Info: // Ignore any errors mentioned above, they are not relevant. //
[2024:04:21:03:31:30]: Info:
[2024:04:21:03:31:30]: Info: Found H.264 encoder: libx264 [software]
[2024:04:21:03:31:30]: Info: Adding avahi service Sunshine
[2024:04:21:03:31:30]: Info: Configuration UI available at [https://localhost:47990]
[2024:04:21:03:31:31]: Info: Avahi service Sunshine successfully established.
[2024:04:21:03:31:32]: Info: Terminate handler called
tail: /home/garulf/.config/sunshine/sunshine.log: file truncated
[2024:04:21:03:31:33]: Info: Sunshine version: 0.22.2
[2024:04:21:03:31:33]: Info: /dev/dri/card0 -> nvidia-drm
[2024:04:21:03:31:33]: Info: System tray created
[2024:04:21:03:31:33]: Error: Environment variable WAYLAND_DISPLAY has not been defined
[2024:04:21:03:31:33]: Info: Detecting monitors
[2024:04:21:03:31:33]: Info: Detected monitor 0: DP-0, connected: true
[2024:04:21:03:31:33]: Info: Detected monitor 1: DP-1, connected: false
[2024:04:21:03:31:33]: Info: Detected monitor 2: HDMI-0, connected: true
[2024:04:21:03:31:33]: Info: Detected monitor 3: DP-2, connected: false
[2024:04:21:03:31:33]: Info: Detected monitor 4: DP-3, connected: false
[2024:04:21:03:31:33]: Info: Detected monitor 5: DP-4, connected: true
[2024:04:21:03:31:33]: Info: Detected monitor 6: DP-5, connected: false
[2024:04:21:03:31:33]: Info: Detected monitor 7: USB-C-0, connected: false
[2024:04:21:03:31:33]: Info: // Testing for available encoders, this may generate errors. You can safely ignore those errors. //
[2024:04:21:03:31:33]: Info: Trying encoder [nvenc]
[2024:04:21:03:31:33]: Info: Screencasting with X11
[2024:04:21:03:31:33]: Info: Configuring selected monitor (5) to stream
[2024:04:21:03:31:34]: Info: Streaming display: DP-4 with res 2560x1440 offset by 1440x560
[2024:04:21:03:31:34]: Info: SDR color coding [Rec. 601]
[2024:04:21:03:31:34]: Info: Color depth: 8-bit
[2024:04:21:03:31:34]: Info: Color range: [JPEG]
[2024:04:21:03:31:34]: Error: [AVHWDeviceContext @ 0x2d549c0] Cannot load libcuda.so.1
[2024:04:21:03:31:34]: Error: [AVHWDeviceContext @ 0x2d549c0] Could not dynamically load CUDA
[2024:04:21:03:31:34]: Error: Failed to create a CUDA device: Operation not permitted
[2024:04:21:03:31:34]: Info: SDR color coding [Rec. 601]
[2024:04:21:03:31:34]: Info: Color depth: 8-bit
[2024:04:21:03:31:34]: Info: Color range: [JPEG]
[2024:04:21:03:31:34]: Error: [AVHWDeviceContext @ 0x2d56140] Cannot load libcuda.so.1
[2024:04:21:03:31:34]: Error: [AVHWDeviceContext @ 0x2d56140] Could not dynamically load CUDA
[2024:04:21:03:31:34]: Error: Failed to create a CUDA device: Operation not permitted
[2024:04:21:03:31:34]: Info: Encoder [nvenc] failed
[2024:04:21:03:31:34]: Info: Trying encoder [vaapi]
[2024:04:21:03:31:34]: Info: Screencasting with X11
[2024:04:21:03:31:34]: Info: Configuring selected monitor (5) to stream
[2024:04:21:03:31:34]: Info: Streaming display: DP-4 with res 2560x1440 offset by 1440x560
[2024:04:21:03:31:34]: Info: SDR color coding [Rec. 601]
[2024:04:21:03:31:34]: Info: Color depth: 8-bit
[2024:04:21:03:31:34]: Info: Color range: [JPEG]
[2024:04:21:03:31:34]: Error: [h264_vaapi @ 0x2d54540] No usable encoding entrypoint found for profile VAProfileH264High (7).
[2024:04:21:03:31:34]: Info: Retrying with fallback configuration options for [h264_vaapi] after error: Function not implemented
[2024:04:21:03:31:34]: Error: [h264_vaapi @ 0x2e870c0] No usable encoding entrypoint found for profile VAProfileH264High (7).
[2024:04:21:03:31:34]: Error: Could not open codec [h264_vaapi]: Function not implemented
[2024:04:21:03:31:34]: Info: SDR color coding [Rec. 601]
[2024:04:21:03:31:34]: Info: Color depth: 8-bit
[2024:04:21:03:31:34]: Info: Color range: [JPEG]
[2024:04:21:03:31:34]: Error: [h264_vaapi @ 0x2e870c0] No usable encoding entrypoint found for profile VAProfileH264High (7).
[2024:04:21:03:31:34]: Info: Retrying with fallback configuration options for [h264_vaapi] after error: Function not implemented
[2024:04:21:03:31:34]: Error: [h264_vaapi @ 0x2d54540] No usable encoding entrypoint found for profile VAProfileH264High (7).
[2024:04:21:03:31:34]: Error: Could not open codec [h264_vaapi]: Function not implemented
[2024:04:21:03:31:34]: Info: SDR color coding [Rec. 601]
[2024:04:21:03:31:34]: Info: Color depth: 8-bit
[2024:04:21:03:31:34]: Info: Color range: [JPEG]
[2024:04:21:03:31:34]: Error: [h264_vaapi @ 0x2d54540] No usable encoding entrypoint found for profile VAProfileH264High (7).
[2024:04:21:03:31:35]: Info: Retrying with fallback configuration options for [h264_vaapi] after error: Function not implemented
[2024:04:21:03:31:35]: Error: [h264_vaapi @ 0x2e870c0] No usable encoding entrypoint found for profile VAProfileH264High (7).
[2024:04:21:03:31:35]: Error: Could not open codec [h264_vaapi]: Function not implemented
[2024:04:21:03:31:35]: Info: SDR color coding [Rec. 601]
[2024:04:21:03:31:35]: Info: Color depth: 8-bit
[2024:04:21:03:31:35]: Info: Color range: [JPEG]
[2024:04:21:03:31:35]: Error: [h264_vaapi @ 0x2e870c0] No usable encoding entrypoint found for profile VAProfileH264High (7).
[2024:04:21:03:31:35]: Info: Retrying with fallback configuration options for [h264_vaapi] after error: Function not implemented
[2024:04:21:03:31:35]: Error: [h264_vaapi @ 0x2d54540] No usable encoding entrypoint found for profile VAProfileH264High (7).
[2024:04:21:03:31:35]: Error: Could not open codec [h264_vaapi]: Function not implemented
[2024:04:21:03:31:35]: Info: Encoder [vaapi] failed
[2024:04:21:03:31:35]: Info: Trying encoder [software]
[2024:04:21:03:31:35]: Info: Screencasting with X11
[2024:04:21:03:31:35]: Info: Configuring selected monitor (5) to stream
[2024:04:21:03:31:35]: Info: Streaming display: DP-4 with res 2560x1440 offset by 1440x560
[2024:04:21:03:31:35]: Info: SDR color coding [Rec. 601]
[2024:04:21:03:31:35]: Info: Color depth: 8-bit
[2024:04:21:03:31:35]: Info: Color range: [JPEG]
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] using cpu capabilities: MMX2 SSE2Fast SSSE3 SSE4.2 AVX FMA3 BMI2 AVX2
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] profile High, level 4.2, 4:2:0, 8-bit
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] frame I:1     Avg QP:31.00  size:  1203
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] mb I  I16..4: 99.9%  0.0%  0.0%
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] 8x8 transform intra:0.0%
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] coded y,uvDC,uvAC intra: 0.0% 0.0% 0.0%
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] i16 v,h,dc,p: 97%  0%  3%  0%
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] i8 v,h,dc,ddl,ddr,vr,hd,vl,hu:  0%  0% 75% 12%  0%  0%  0%  0% 12%
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] i4 v,h,dc,ddl,ddr,vr,hd,vl,hu:  0%  0% 100%  0%  0%  0%  0%  0%  0%
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] i8c dc,h,v,p: 100%  0%  0%  0%
[2024:04:21:03:31:35]: Info: [libx264 @ 0x2d54540] kb/s:577.44
[2024:04:21:03:31:35]: Info: Screencasting with X11
[2024:04:21:03:31:35]: Info: Configuring selected monitor (5) to stream
[2024:04:21:03:31:35]: Info: Streaming display: DP-4 with res 2560x1440 offset by 1440x560
[2024:04:21:03:31:35]: Info:
[2024:04:21:03:31:35]: Info: // Ignore any errors mentioned above, they are not relevant. //
[2024:04:21:03:31:35]: Info:
[2024:04:21:03:31:35]: Info: Found H.264 encoder: libx264 [software]
[2024:04:21:03:31:35]: Info: Adding avahi service Sunshine
[2024:04:21:03:31:35]: Info: Configuration UI available at [https://localhost:47990]
[2024:04:21:03:31:36]: Info: Avahi service Sunshine successfully established.
```

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.20240317.614b461`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

This *was* working before but after updating sunshine it's been unable to use nvenc. Any help would be greatly appreciated

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305688
