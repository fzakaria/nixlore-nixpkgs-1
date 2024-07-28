From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: vulkan fails to create a GPU accelerated window surface (Solution: Don't use AMDVLK)
Date: Sun, 28 Jul 2024 13:58:47 +0000
Message-ID: <330577.c2254528868@nixpkgs.nixlore.dev>
In-Reply-To: <330577@nixpkgs.nixlore.dev>
References: <330577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330577#issuecomment-2254528868
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I Just noticed that your GPU name in the logs is a bit odd. Mine has the ` (RADV NAVI21)` suffix, and as far as I remember it always showed up like that in applications. Yours doesn't – are you using the RADV driver from Mesa, or is there a chance you're using the proprietary amdvlk one?

You are right! I received a similar error when checking:
```
 vulkaninfo | grep 'Driver Name'
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/wis0bx9jxzcklxpmh1lhsg325g70wxns-mesa-24.1.2-drivers/lib/libvulkan_virtio.so. Skipping this driver.
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/wis0bx9jxzcklxpmh1lhsg325g70wxns-mesa-24.1.2-drivers/lib/libvulkan_dzn.so. Skipping this driver.
```

So I dug and found this variable to force RADV:
```
VK_ICD_FILENAMES = "${pkgs.mesa.drivers}/share/vulkan/icd.d/radeon_icd.x86_64.json";
```

after that it seems my issue may be resolved.  Thanks for your help. I've been trying to get this working since Beta 1. :0)
