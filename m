From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sun, 19 Jan 2025 21:57:07 +0000
Message-ID: <368427.c2601036666@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2601036666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this PR on my non-NixOS Linux Mint install with X11 Cinnamon and NixGL. After adding a YouTube source, no audio would play and the desktop detected no audio playing from grayjay (didn't show up at all)

output from `nix-build -A grayjay && nix run --impure github:normalcea/nixGL-fork -- ./result/bin/Grayjay`

``` bash

# Likely nixGL specific on my end

CEF:MESA-LOADER: failed to open dri: /nix/store/ak5hicfnzhd1kwk7dzlyy4w8sg8zq8hn-mesa-24.3.3/lib/gbm/dri_gbm.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/gbm:/nix/store/ak5hicfnzhd1kwk7dzlyy4w8sg8zq8hn-mesa-24.3.3/lib/gbm, suffix _gbm)

# (later when playing a video, no audio plays)

CEF:ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/y26wywsahsr3swpnlm4b41px4c035mva-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
CEF:[2761966:2761966:0119/164821.833698:ERROR:alsa_util.cc(204)] PcmOpen: default,No such device or address
CEF:ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/y26wywsahsr3swpnlm4b41px4c035mva-alsa-lib-1.2.13/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
CEF:[2761966:2761966:0119/164821.833781:ERROR:alsa_util.cc(204)] PcmOpen: plug:default,No such device or address

# (after running for a while)

CEF:Warning: libX11-xcb.so.1: cannot open shared object file: No such file or directory
CEF:Warning: loader_icd_scan: Failed loading library associated with ICD JSON /usr/lib/x86_64-linux-gnu/libvulkan_intel.so. Ignoring this JSON
CEF:Warning: libLLVM-17.so.1: cannot open shared object file: No such file or directory
CEF:Warning: loader_icd_scan: Failed loading library associated with ICD JSON /usr/lib/x86_64-linux-gnu/libvulkan_lvp.so. Ignoring this JSON
CEF:Warning: libLLVM-17.so.1: cannot open shared object file: No such file or directory
CEF:Warning: loader_icd_scan: Failed loading library associated with ICD JSON /usr/lib/x86_64-linux-gnu/libvulkan_radeon.so. Ignoring this JSON
CEF:Warning: libzstd.so.1: cannot open shared object file: No such file or directory
CEF:Warning: loader_icd_scan: Failed loading library associated with ICD JSON /usr/lib/x86_64-linux-gnu/libvulkan_virtio.so. Ignoring this JSON
CEF:Warning: vkCreateInstance: Found no drivers!
CEF:Warning: vkCreateInstance failed with VK_ERROR_INCOMPATIBLE_DRIVER
CEF:    at CheckVkSuccessImpl (../../third_party/dawn/src/dawn/native/vulkan/VulkanError.cpp:106)
CEF:
CEF:[2751991:2751991:0119/164219.507537:ERROR:gpu_blocklist.cc(71)] Unable to get gpu adapter
```

Also is there any information for building on darwin? The derivation is very Linux-centric with no guardrails on Linux only dependencies used (x11, alsa-lib, etc) as Grayjay advertises being cross-platform.

TL;DR
- Builds successfully.
- No sound plays from application. 
- Various shared object file warnings related to graphics.
