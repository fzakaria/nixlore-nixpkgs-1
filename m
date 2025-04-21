From: "HuzaifaTP" <HuzaifaTP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lmstudio-cuda / lmstudio-rocm
Date: Mon, 21 Apr 2025 14:16:59 +0000
Message-ID: <340346.c2818505816@nixpkgs.nixlore.dev>
In-Reply-To: <340346@nixpkgs.nixlore.dev>
References: <340346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340346#issuecomment-2818505816
X-GitHub-Login: HuzaifaTP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > [@ob7](https://github.com/ob7) nothing at all really for getting vulkan, lmstudio automatically on startup detected vulkan runtime and I was able to select and load it, with 7900XT graphics its a little strange as ROCM is stated as being incompatible but yet upon selecting it and using its run time to load and query a model it is functioning fine by which I deduce that rocm works on lmstudio but that is specifically for 7900XT, tried the same on 5700XT but it ROCM runtime failed. Vulkan worked for both cards
> > > ```
> > >   hardware.amdgpu.amdvlk.enable = true;
> > > ```
> > 
> > 
> > An update on this rocm was able to use GPU as I had not set the right environment variable for my GPU version (11.0.0) which determines the underlying binaries that the runtime will execute for the compatible version, after which rocm runtime was able to use GPU for compute
> 
> Got an idea on how to do that?

@KingKrouch via the following variables, let me know if it works :
```
    environment.variables = {
      HSA_OVERRIDE_GFX_VERSION = "11.0.0";
    };
```
