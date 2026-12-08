From: "tuxnode" <tuxnode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor vulkan errors on non-nixos distros
Date: Tue, 08 Dec 2026 08:41:04 +0000
Message-ID: <337761.c7511229264@nixpkgs.nixlore.dev>
In-Reply-To: <337761@nixpkgs.nixlore.dev>
References: <337761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337761#issuecomment-7511229264
X-GitHub-Login: tuxnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible with `zed-editor` 1.31.0 on Kali rolling (non-NixOS), Intel UHD 750.

Zed starts but no window:
Zed failed to open a window: Failed to create surface: Failed to create surface for any enabled backend: {}

With `VK_LOADER_DEBUG=error,warn,driver`:

1. The loader finds `/usr/share/vulkan/icd.d/intel_icd.json`, but its `library_path` is the bare name `libvulkan_intel.so`, which the Nix loader cannot resolve.
2. Rewriting the ICD to use `/usr/lib/x86_64-linux-gnu/libvulkan_intel.so` gets further, then fails on a missing dependency:
libxcb-dri3.so.0: cannot open shared object file: No such file or directory
loader_icd_scan: Failed loading library associated with ICD JSON ...
vkCreateInstance: Found no drivers!

The Nix glibc ld.so search path contains only `/nix/store` paths, not `/usr/lib`. Adding `/usr/lib/x86_64-linux-gnu` to `LD_LIBRARY_PATH` is not viable here: system glibc is 2.43 while this Zed build requires `GLIBC_2.44`.

System `vulkaninfo` / `glxinfo` work fine, so the GPU/driver stack itself is OK.

Environment:
- OS: Kali GNU/Linux Rolling 2026.4
- GPU: Intel UHD Graphics 750 (RocketLake, i915)
- Nix: 2.36.0
- nixpkgs: 27.05pre1135301.9166c1c574e3
- zed-editor: 1.31.0 (from `flake:nixpkgs`)

This is likely the current manifestation of the original report. `nixGL` is still the suggested workaround.
