From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv vaapi support
Date: Mon, 05 Aug 2024 01:30:45 +0000
Message-ID: <331756.c2268009479@nixpkgs.nixlore.dev>
In-Reply-To: <331756@nixpkgs.nixlore.dev>
References: <331756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331756#issuecomment-2268009479
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  services.xserver.enable = true;  
  services.xserver.videoDrivers = [ "modesetting" ];
  hardware.amdgpu.initrd.enable = true;
 #  https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1473815585
  environment.variables = {
    # VAAPI and VDPAU config for accelerated video.
    # See https://wiki.archlinux.org/index.php/Hardware_video_acceleration
    "VDPAU_DRIVER" = "radeonsi";
    "LIBVA_DRIVER_NAME" = "radeonsi";
  };

  # amd显卡驱动 驱动可能默认配置了 无需手动

  # Enable OpenGL
#  hardware.graphics = {
#    enable = true;
 #   enable32Bit = true;
  #  extraPackages = with pkgs; [
   #   mesa
    #];
   # extraPackages32 = with pkgs.pkgsi686Linux; [
    #  mesa
    #];
  #};
```
The graphics driver seems to be the best configuration by default so I deleted a little bit These listed configurations can be deleted? But it's already working, so I'm not testing it anymore.
![图片](https://github.com/user-attachments/assets/57be0688-0725-45dd-b564-d24cdc543828)


```
❯ nix-shell -p libva-utils --run vainfo
Trying display: wayland
libva info: VA-API version 1.22.0
libva info: User environment variable requested driver 'radeonsi'
libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
libva info: Found init function __vaDriverInit_1_22
libva info: va_openDriver() returns 0
vainfo: VA-API version: 1.22 (libva 2.22.0)
vainfo: Driver version: Mesa Gallium driver 24.1.4 for AMD Radeon RX 580 Series (radeonsi, polaris10, LLVM 18.1.8, DRM 3.54, 6.6.43)
vainfo: Supported profile and entrypoints
      VAProfileMPEG2Simple            : VAEntrypointVLD
      VAProfileMPEG2Main              : VAEntrypointVLD
      VAProfileVC1Simple              : VAEntrypointVLD
      VAProfileVC1Main                : VAEntrypointVLD
      VAProfileVC1Advanced            : VAEntrypointVLD
      VAProfileH264ConstrainedBaseline: VAEntrypointVLD
      VAProfileH264ConstrainedBaseline: VAEntrypointEncSlice
      VAProfileH264Main               : VAEntrypointVLD
      VAProfileH264Main               : VAEntrypointEncSlice
      VAProfileH264High               : VAEntrypointVLD
      VAProfileH264High               : VAEntrypointEncSlice
      VAProfileHEVCMain               : VAEntrypointVLD
      VAProfileHEVCMain               : VAEntrypointEncSlice
      VAProfileHEVCMain10             : VAEntrypointVLD
      VAProfileJPEGBaseline           : VAEntrypointVLD
      VAProfileNone                   : VAEntrypointVideoProc

```
