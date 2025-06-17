From: "Vaisakhkm2625" <Vaisakhkm2625@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: niri: mesa error
Date: Tue, 17 Jun 2025 23:25:05 +0000
Message-ID: <373273.c2982097921@nixpkgs.nixlore.dev>
In-Reply-To: <373273@nixpkgs.nixlore.dev>
References: <373273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373273#issuecomment-2982097921
X-GitHub-Login: Vaisakhkm2625
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, i missed the `export`, still didn't fixed the issue though...

I don't wanted to spam here much more , as i am using flakes from github version and this nixpkgs issue..  but i feel like this might be relevent for this issue too.. hence asking.. 

```
2025-06-17T23:03:42.643638Z  INFO niri: starting version 25.05.1 (unknown commit)
2025-06-17T23:03:42.700341Z DEBUG niri_config: loaded config from "/home/vaisakh/.config/niri/config.kdl"
2025-06-17T23:03:42.763945Z DEBUG niri::backend::tty: attempting to use render node from config: "/dev/dri/card1"
2025-06-17T23:03:42.764008Z  WARN niri::backend::tty: DRM node "/dev/dri/card1" is not a render node
2025-06-17T23:03:42.764124Z  INFO niri::backend::tty: using as the render node: "/dev/dri/renderD128"
2025-06-17T23:03:42.801837Z DEBUG niri::backend::tty: device added: 57857 "/dev/dri/card1"
MESA-LOADER: failed to open dri: /nix/store/bhp0fdci3f662hiklc074nw13i0xyd1f-mesa-24.2.8-drivers/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /nix/store/bhp0fdci3f662hiklc074nw13i0xyd1f-mesa-24.2.8-drivers/lib/gbm, suffix _gbm)
2025-06-17T23:03:43.085511Z  WARN niri::backend::tty: error adding device: No such file or directory (os error 2)
2025-06-17T23:03:43.085577Z  INFO niri: listening on Wayland socket: wayland-2
2025-06-17T23:03:43.085608Z  INFO niri: IPC listening on: /run/user/1000/niri.wayland-2.2618.sock
2025-06-17T23:03:43.087576Z  INFO niri::utils::xwayland::satellite: error spawning xwayland-satellite at "xwayland-satellite", disabling integration: No such file or directory (os error 2)
2025-06-17T23:03:46.593349Z DEBUG niri::backend::tty: pausing session
```
but gdm is not there in the mentioned path too though
```
 export GBM_BACKENDS_PATH="$(nix build --no-link --print-out-paths nixpkgs\#mesa.drivers)/lib/gbm"

❮ $GBM_BACKENDS_PATH                                                                              
zsh: no such file or directory: /nix/store/bhp0fdci3f662hiklc074nw13i0xyd1f-mesa-24.2.8-drivers/lib/gbm

❯ cd /nix/store/bhp0fdci3f662hiklc074nw13i0xyd1f-mesa-24.2.8-drivers/lib/   

store/bhp0fdci3f662hiklc074nw13i0xyd1f-mesa-24.2.8-drivers/lib🔒 
❯ ls
 d3d                libEGL_mesa.so.0.0.0         libVkLayer_MESA_device_select.so   libvulkan_lvp.so       libxatracker.so.2
 dri                libGLX_mesa.so               libVkLayer_MESA_overlay.so         libvulkan_nouveau.so   libxatracker.so.2.5.0
 vdpau              libGLX_mesa.so.0             libvulkan_dzn.so                   libvulkan_radeon.so   
 libEGL_mesa.so     libGLX_mesa.so.0.0.0         libvulkan_intel.so                 libvulkan_virtio.so   
 libEGL_mesa.so.0   libVkLayer_INTEL_nullhw.so   libvulkan_intel_hasvk.so           libxatracker.so       
```

is this a version issue? where `libgbm` is missing? but i pulled the main branch from git, so it has libgdm
