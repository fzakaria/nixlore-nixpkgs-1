From: "Martin-Lndbl" <Martin-Lndbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu - radv is not a conformant Vulkan implementation,testing use only.
Date: Tue, 30 Jul 2024 16:51:13 +0000
Message-ID: <330899.c2258791420@nixpkgs.nixlore.dev>
In-Reply-To: <330899@nixpkgs.nixlore.dev>
References: <330899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330899#issuecomment-2258791420
X-GitHub-Login: Martin-Lndbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip @JohnRTitor. Unfortunately this only adds another warning to the `vulkaninfo` output:
```console
WARNING: [Loader Message] Code 0 : terminator_CreateInstance: Received return code -3 from call to vkCreateInstance in ICD /nix/store/f4xmg76b4rrp83ghxixwc7zgrb7dv3kd-amdvlk-2024.Q2.3/lib/amdvlk64.so. Skipping this driver.
```

This applies as well when adding the package manually (as specified in the [NixOs Manual](https://nixos.org/manual/nixos/unstable/index.html#sec-gpu-accel-vulkan-amd)):
```nix
hardware.graphics.extraPackages = [
    pkgs.amdvlk
];
```

I also want to note that the following part of my config wasn't necessary when it worked 6 months ago even though the R9 390 is using the GCN2 instruction set.
```nix
boot.kernelParams = [ "radeon.cik_support=0" "amdgpu.cik_support=1" ];
```
