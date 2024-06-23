From: "matteobongio" <matteobongio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulkan not working on switchable nvidia graphics on System76 Gazelle
Date: Sun, 23 Jun 2024 16:22:01 +0000
Message-ID: <321995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321995
X-GitHub-Login: matteobongio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I cannot get vulkan to work, when I run vkcube-wayland I get:
```
Selected GPU 1: NVIDIA GeForce RTX 3050 Laptop GPU, type: DiscreteGpu
Can't find our preferred formats... Falling back to first exposed format. Rendering may be incorrect.
fish: Job 1, 'vkcube-wayland' terminated by signal SIGSEGV (Address boundary error)
```

when I run vulkan-info --summary I get these errors:
```
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/fh3p3s1gg0ick2f295zfwi2jlr78166r-mesa-24.1.1-drivers/lib/libvulkan_dzn.so. Skipping this driver.
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/fh3p3s1gg0ick2f295zfwi2jlr78166r-mesa-24.1.1-drivers/lib/libvulkan_virtio.so. Skipping this driver.
ERROR while creating surface for extension VK_KHR_xcb_surface : /build/source/vulkaninfo/./vulkaninfo.h:245:vkGetPhysicalDeviceSurfacePresentModesKHR failed with ERROR_UNKNOWN
ERROR while creating surface for extension VK_KHR_xlib_surface : /build/source/vulkaninfo/./vulkaninfo.h:245:vkGetPhysicalDeviceSurfacePresentModesKHR failed with ERROR_UNKNOWN
ERROR while creating surface for extension VK_KHR_wayland_surface : /build/source/vulkaninfo/./vulkaninfo.h:245:vkGetPhysicalDeviceSurfacePresentModesKHR failed with ERROR_UNKNOWN
```

### Steps To Reproduce
Steps to reproduce the behavior:
I am using flakes on nixos-unstable with nixos-hardware. 
[link to the graphics setup](https://github.com/NixOS/nixos-hardware/blob/master/system76/gaze18/default.nix)
I am the one that wrote this, I'm hoping to fix it.

### Expected behavior
vkcube is supposed to render.

### Additional context
13th Gen Intel® Core™ i9-13900H
NVIDIA GeForce RTX 3050 (laptop)
[link to my config](https://github.com/matteobongio/nixos)


### Notify maintainers

@k900
@SuperSandro2000 
@aidalgol 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.11 (Vicuna), 24.11.20240613.e9ee548`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qqwr649pc0qprc9lw2fmdsi1km6p7q2h-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321995
