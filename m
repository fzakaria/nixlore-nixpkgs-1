From: "systemofapwne" <systemofapwne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium applications have EGL errors and graphical glitches when using Ozone Wayland
Date: Mon, 17 Feb 2025 22:41:27 +0000
Message-ID: <334175.c2664180450@nixpkgs.nixlore.dev>
In-Reply-To: <334175@nixpkgs.nixlore.dev>
References: <334175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334175#issuecomment-2664180450
X-GitHub-Login: systemofapwne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have this same issue with an NVIDIA 4090, 13900K on arch. Strangely enough, only in Brave. Chromium and Chrome both work and have hardware acceleration working.

Not on nix either but I have similar issues on my system (Manjaro) with chrome related apps.
I have a chrome-flags.conf and various symlinks to this file to apply similar configs to related apps like spotify, element-desktop, brave, chromium, vscode etc.
This chrome-flags.conf forces all chrome based apps to use wayland, rather than xwayland and also is supposed to tweak GPU acceleration.
However, only brave and element-desktop so far seem to break. vscode, chromium and spotify are fine.

It all worked up until this morning. Out of the blue, brave and element-desktop stopped working by today evening. The system has not been updated between "working state" and "broken state", which makes this issue even way more strange. Reinstall of all packages didn't help either.

This here is my chrome-flags.conf
```ini
##### Hardware Acceleration

### General settings for enabling hardware acceleration
# https://www.reddit.com/r/chrome/comments/qbp1vs/what_happened_to_vaapi_in_chrome_95/
--ignore-gpu-blocklist
--enable-oop-rasterization
--enable-gpu-compositing
--enable-gpu-rasterization
--enable-accelerated-2d-canvas
--enable-zero-copy
--enable-raw-draw
# Vulkan rendering UNSTABLE on Intel & nVidia GPU on Wayland
#--enable-vulkan


### Video hardware decoding (needs --use-gl=desktop on X11 or --use-gl=egl on Wayland)
--enable-accelerated-video-decode
--enable-accelerated-mjpeg-decode

## ALL EXPERIMENTAL FEATURES
#--enable-features=VaapiVideoDecoder,CanvasOopRasterization,RawDraw,Vulkan,SkiaGraphite,UseOzonePlatform,WaylandWindowDecorations
## Graphite is not yet supported on all platforms -> Disable
#--enable-features=VaapiVideoDecoder,CanvasOopRasterization,RawDraw,Vulkan,UseOzonePlatform,WaylandWindowDecorations
## RawDraw UNSTABLE on Intel GPU -> Disable for all platforms
#--enable-features=VaapiVideoDecoder,CanvasOopRasterization,Vulkan,UseOzonePlatform,WaylandWindowDecorations
## Vulkan UNSTABLE on Intel & nVidia GPU on Wayland -> Disable for all platforms
--enable-features=VaapiVideoDecoder,CanvasOopRasterization,UseOzonePlatform,WaylandWindowDecorations

# Explicitely disable features
# FIX FOR CHROMIUM 98 regarding Ozone: https://bbs.archlinux.org/viewtopic.php?id=244031&p=26
--disable-features=SkiaGraphite,RawDraw,Vulkan,UseChromeOSDirectVideoDecoder

### Enable skia (UNSTABLE on Intel GPU -> Disable for all platforms)
# --enable-skia-graphite
# --skia-graphite
# #--skia-graphite-backend=dawn   # Default
# --pdf-use-skia-renderer

# WebGPU (Still in development - Not worth to be activated yet)
# --enable-unsafe-webgpu
# --enable-webgpu-developer-features


### Force wayland rendering
#### FOLLOWING LINES ARE BROKEN RIGHT NOW
--ozone-platform=wayland
--enable-wayland-ime
```

> 
> EDIT:
> 
> Was able to solve this by removing `--enable-features=UseOzonePlatform --ozone-platform=wayland` from `~/.config/brave-flags.conf`. I cannot recall if I had added this or if it was added by an older version of the binary. Had noticed this when comparing command line field on `chrome://gpu`/`brave://gpu` between Chromium and Brave.

A note to your solution: You simply disable the wayland protocol for chrome based apps so they run on xwayland now. Not a real solution, if you work on a wayland platform and want maximum compatibilits/integreation.
E.g. when I disable native wayland on brave, resizing brave shows artifacts. Also (can be unrelated) using CTRL + MouseWheel on brave, CTRL gets stuck until I reboot for *all* apps: I simply cannot scroll anymore in brave, even when let go from CTRL. Further more, scrolling normally on a site, it seems to skip many scrolls (scrolling is way faster now)
