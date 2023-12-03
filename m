From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rog-control-center fails to start: NoGlutinConfigs
Date: Sun, 03 Dec 2023 00:45:41 +0000
Message-ID: <271793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271793
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As per title, `rog-control-center` stopped working in the last 2-4 weeks.

I'm not sure what's up. Is everything okay with our EGL/GLX setups on nixos-unstable. (amd/amd graphics here, currently testing with iGPU only enabled)

```
> rog-control-center
WARN: Did not find a dGPU on this system, dGPU status won't be avilable
ERROR: Exiting because of error: NoGlutinConfigs(ConfigTemplate { color_buffer_type: Rgb { r_size: 8, g_size: 8, b_size: 8 }, alpha_size: 8, depth_size: 0, stencil_size: 0, num_samples: None, min_swap_interval: None, max_swap_interval: None, config_surface_types: WINDOW, api: None, transparency: false, single_buffering: false, stereoscopy: None, float_pixels: false, max_pbuffer_width: None, hardware_accelerated: None, max_pbuffer_height: None, native_window: None }, Error { raw_code: None, raw_os_message: None, kind: NotFound }) on event Resumed
Error: Eframe(NoGlutinConfigs(ConfigTemplate { color_buffer_type: Rgb { r_size: 8, g_size: 8, b_size: 8 }, alpha_size: 8, depth_size: 0, stencil_size: 0, num_samples: None, min_swap_interval: None, max_swap_interval: None, config_surface_types: WINDOW, api: None, transparency: false, single_buffering: false, stereoscopy: None, float_pixels: false, max_pbuffer_width: None, hardware_accelerated: None, max_pbuffer_height: None, native_window: None }, Error { raw_code: None, raw_os_message: None, kind: NotFound }))
```

`Error: Eframe(NoGlutinConfigs(ConfigTemplate { color_buffer_type: Rgb { r_size: 8, g_size: 8, b_size: 8 }, alpha_size: 8, depth_size: 0, stencil_size: 0, num_samples: None, min_swap_interval: None, max_swap_interval: None, config_surface_types: WINDOW, api: None, transparency: false, single_buffering: false, stereoscopy: None, float_pixels: false, max_pbuffer_width: None, hardware_accelerated: None, max_pbuffer_height: None, native_window: None }, Error { raw_code: None, raw_os_message: None, kind: NotFound }))`

This was reported upstream, but I'm nervous its a NixOS-only issue we need to address: https://gitlab.com/asus-linux/asusctl/-/issues/417

cc: @jacekpoz 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to start `rog-control-center` on Sway on `nixos-unstable`.

cc:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271793
