From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: melonDS: fails to resolve audio backends when launched on NixOS due to missing `pipewire-0.3` symbols
Date: Wed, 11 Jun 2025 21:56:22 +0000
Message-ID: <409850.c2964394913@nixpkgs.nixlore.dev>
In-Reply-To: <409850@nixpkgs.nixlore.dev>
References: <409850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409850#issuecomment-2964394913
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue with sddm-astronaut package, makes theme unusable. May be related to ffmpeg

log for ❯ sddm-greeter-qt6 --test-mode --theme /run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/

```log
High-DPI autoscaling Enabled
Reading from "/nix/store/i928vi21wv3zmwvg4x7pi8gnbkxf1554-desktops/share/wayland-sessions/hyprland-uwsm.desktop"
Loading theme configuration from "/run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Themes/hyprland_kath.conf"
Socket error:  "QLocalSocket::connectToServer: Invalid name"
Loading file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Main.qml...
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
qt.multimedia.ffmpeg: Using Qt multimedia with FFmpeg version 7.1.1 GPL version 3 or later
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
Adding view for "eDP-1" QRect(0,0 1920x1080)
Input #0, mov,mp4,m4a,3gp,3g2,mj2, from '/run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Backgrounds/hyprland_kath.mp4':
  Metadata:
    major_brand     : isom
    minor_version   : 512
    compatible_brands: isomiso2avc1mp41
    encoder         : Lavf58.76.100
  Duration: 00:00:13.67, start: 0.000000, bitrate: 627 kb/s
  Stream #0:0[0x1](und): Video: h264 (High) (avc1 / 0x31637661), yuv420p(progressive), 1920x1080 [SAR 1:1 DAR 16:9], 625 kb/s, 15 fps, 15 tbr, 15360 tbn (default)
      Metadata:
        handler_name    : VideoHandler
qml: Loading file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Main.qml...
Adding view for "grimblastVD" QRect(1920,0 960x540)
Input #0, mov,mp4,m4a,3gp,3g2,mj2, from '/run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Backgrounds/hyprland_kath.mp4':
  Metadata:
    major_brand     : isom
    minor_version   : 512
    compatible_brands: isomiso2avc1mp41
    encoder         : Lavf58.76.100
  Duration: 00:00:13.67, start: 0.000000, bitrate: 627 kb/s
  Stream #0:0[0x1](und): Video: h264 (High) (avc1 / 0x31637661), yuv420p(progressive), 1920x1080 [SAR 1:1 DAR 16:9], 625 kb/s, 15 fps, 15 tbr, 15360 tbn (default)
      Metadata:
        handler_name    : VideoHandler
        vendor_id       : [0][0][0][0]
qml: Video started.
```
