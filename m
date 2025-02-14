From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nvidia] Steam: Hardware accelerated clip export is broked
Date: Fri, 14 Feb 2025 11:53:44 +0000
Message-ID: <378346.c2659139475@nixpkgs.nixlore.dev>
In-Reply-To: <378346@nixpkgs.nixlore.dev>
References: <378346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378346#issuecomment-2659139475
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this even intended to work?
> 
> This does not smell like a Nixpkgs bug. Please confirm that it works on other distros with the same Nvidia driver and Steam versions.

I can currently only test the Flatpak version, and yeah, it also didn't work.
```shell
        "x11/vdpau" : {
          "renderer" : "NVIDIA VDPAU Driver Shared Library  570.86.16  Fri Jan 24 20:23:33 UTC 2025\n",
          "version" : null
        },
        "x11/vaapi" : {
          "messages" : [
            "libva info: VA-API version 1.22.0",
            "libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so",
            "libva error: dlopen of /run/opengl-driver/lib/dri/nvidia_drv_video.so failed: /run/opengl-driver/lib/dri/nvidia_drv_video.so: wrong ELF class: ELFCLASS64",
            "libva info: Trying to open /run/opengl-driver-32/lib/dri/nvidia_drv_video.so",
            "libva info: Found init function __vaDriverInit_1_0",
            "libva error: /run/opengl-driver-32/lib/dri/nvidia_drv_video.so init failed",
            "libva info: va_openDriver() returns 1",
            "vaInitialize (va_display, &major_version, &minor_version) failed: operation failed (1)"
          ],
```
From the Steam runtime diagnostic, it looks like Steam requires 32-bit VAAPI. Maybe 32-bit version of [nvidia-vaapi](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/nvidia-vaapi-driver/default.nix#L53) can resolve this issue?
