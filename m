From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Tue, 23 Jul 2024 17:15:08 +0000
Message-ID: <329450.c2245802228@nixpkgs.nixlore.dev>
In-Reply-To: <329450@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#issuecomment-2245802228
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So other changes besides the version:
- nvidia-settings requires vulkan-headers to compile
- additional egl icds were added `20_nvidia_xcb.json`/`20_nvidia_xlib.json`, not sure where these are used yet.
- the open driver is now the recommended default

There is also a bunch of new components for VulkanSC:

> VulkanSC ICD (/usr/lib/libnvidia-vksc-core.so.1), which provides NVIDIA's implementation of VulkanSC. More information about VulkanSC can be found at https://www.khronos.org/vulkansc/ .
> 
> Pipeline Cache Compiler (/usr/bin/nvidia-pcc), which enables offline shader compilation for VulkanSC.
> 
> The VulkanSC ICD configuration file is installed as /etc/vulkansc/icd.d/nvidia_icd.json.
> 
> VulkanSC support is only provided in x86_64 driver packages. Note that the VulkanSC ICD distributed in this package is intended for development purposes only, and is NOT safety certified.

But since I'm not sure how this is used I'm not making any changes to account for these components for now.
