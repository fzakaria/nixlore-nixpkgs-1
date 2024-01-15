From: "CactiChameleon9" <CactiChameleon9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL driver failure on unstable after update
Date: Mon, 15 Jan 2024 21:15:47 +0000
Message-ID: <281009.c1892772158@nixpkgs.nixlore.dev>
In-Reply-To: <281009@nixpkgs.nixlore.dev>
References: <281009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281009#issuecomment-1892772158
X-GitHub-Login: CactiChameleon9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am also experiencing this issue, `glxgears` is using `llvmpipe` and `vkcube` doesn't work with the following error:
```
daniel@danielLaptop ~> vkcube 
Selected GPU 0: AMD Radeon Graphics (RADV RENOIR), type: IntegratedGpu
vulkan: No DRI3 support detected - required for presentation
Note: you can probably enable DRI3 in your Xorg config
```

Here is the relevant part of my nixOS config:
```
    hardware = {
        opengl = {
            enable = true;

            extraPackages = with pkgs; [
                amdvlk
                rocm-opencl-icd
                rocm-opencl-runtime
            ];

            extraPackages32 = with pkgs; [driversi686Linux.amdvlk];

            driSupport = true;
            driSupport32Bit = true;
        };
    };
    environment.variables.AMD_VULKAN_ICD = "RADV";
```

I am running 23.11 with a fair number of graphical apps from unstable
