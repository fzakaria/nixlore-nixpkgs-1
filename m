From: "Yasir-Zafar" <Yasir-Zafar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: melonDS: fails to resolve audio backends when launched on NixOS due to missing `pipewire-0.3` symbols
Date: Thu, 22 May 2025 18:30:29 +0000
Message-ID: <409850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409850
X-GitHub-Login: Yasir-Zafar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

On NixOS, launching melonDS results in missing audio output and logs messages like the following:
```

qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
```
When the emulator is has a game loaded, it fails to produce any audio, and does not get configured through apps like pavucontrol

### Steps to reproduce

1. Install pipewire through services.pipewire.enable
2. install melonDS through environment.systemPackages
3. Run melonDS in a terminal

### Expected behaviour

There should be audio when playing a game through the emulator

### Screenshots

_No response_

### Relevant log output
```console
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
melonDS 1.0
https://melonds.kuribo64.net
Opened "/home/boi/.config/melonDS/melonDS.toml" with FileMode 0x1 (effective mode "rb")
Opened "/home/boi/.config/melonDS/melonDS.toml" with FileMode 0x20 (effective mode "ab")
Opened "/home/boi/.config/melonDS/melonDS.toml" with FileMode 0x1 (effective mode "rb")
MP comm init OK
Audio output frequency: 48000 Hz
EGL Version: 1.5
EGL Extensions: EGL_ANDROID_blob_cache EGL_ANDROID_native_fence_sync EGL_EXT_buffer_age EGL_EXT_config_select_group EGL_EXT_create_context_robustness EGL_EXT_image_dma_buf_import EGL_EXT_image_dma_buf_import_modifiers EGL_EXT_present_opaque EGL_EXT_query_reset_notification_strategy EGL_EXT_surface_compression EGL_EXT_swap_buffers_with_damage EGL_IMG_context_priority EGL_KHR_cl_event2 EGL_KHR_config_attribs EGL_KHR_context_flush_control EGL_KHR_create_context EGL_KHR_create_context_no_error EGL_KHR_fence_sync EGL_KHR_get_all_proc_addresses EGL_KHR_gl_colorspace EGL_KHR_gl_renderbuffer_image EGL_KHR_gl_texture_2D_image EGL_KHR_gl_texture_3D_image EGL_KHR_gl_texture_cubemap_image EGL_KHR_image_base EGL_KHR_no_config_context EGL_KHR_partial_update EGL_KHR_reusable_sync EGL_KHR_surfaceless_context EGL_KHR_swap_buffers_with_damage EGL_EXT_pixel_format_float EGL_KHR_wait_sync EGL_MESA_configless_context EGL_MESA_drm_image EGL_MESA_gl_interop EGL_MESA_image_dma_buf_export EGL_MESA_query_driver EGL_MESA_x11_native_visual_id EGL_WL_bind_wayland_display EGL_WL_create_wayland_buffer_from_image 
Trying version 4.3 (Core)
Got version 4.3 (Core)
Created a OpenGL context
GL_VENDOR: Intel
GL_RENDERER: Mesa Intel(R) HD Graphics 620 (KBL GT2F)
GL_VERSION: 4.6 (Core Profile) Mesa 25.0.6
GL_SHADING_LANGUAGE_VERSION: 4.60
```
### Additional context

If use the following snippet is used in a terminal:

`env LD_LIBRARY_PATH=/run/current-system/sw/lib melonDS`

it works as intended.

I am not sure this a bug on the developers part on or on in regards to packaging, however I can confirm the audio works, using pipewire, on the same version, on other distros.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.11 (Xantusia), 25.11.20250518.292fa7d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/5zmr5mg0myhxy4mxniy87l31yqf0z64a-wkjmkjrfr9ik1blw8zmv9g5xjl412py8-source`

### Notify maintainers

[Artemis Tosini](https://github.com/artemist) <[me@artem.ist](mailto:me@artem.ist)>
[Benjamin Staffin](https://github.com/benley) <[benley@gmail.com](mailto:benley@gmail.com)>
[Scott Hamilton](https://github.com/SCOTT-HAMILTON) <[sgn.hamilton@protonmail.com](mailto:sgn.hamilton@protonmail.com)>
[✉️ Mail to all maintainers](mailto:me@artem.ist,benley@gmail.com,sgn.hamilton@protonmail.com)

@artemist @benley @SCOTT-HAMILTON

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409850
