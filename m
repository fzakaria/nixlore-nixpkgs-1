From: "ilovethensa" <ilovethensa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin hardware acceleration crashes after update
Date: Wed, 20 Nov 2024 22:03:15 +0000
Message-ID: <356535.c2489628946@nixpkgs.nixlore.dev>
In-Reply-To: <356535@nixpkgs.nixlore.dev>
References: <356535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2489628946
X-GitHub-Login: ilovethensa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I see mention of a [similar issue here](https://github.com/jellyfin/jellyfin/issues/12076) that seems related to opencl versions, so perhaps other library versions included in your update are responsible for this regression.
> 
> This is very possible I think. I'm pretty sure Jellyfin mainly uses OpenCL for certain subtitle operations and hardware accelerated HDR-to-SDR tone mapping. Tone mapping doesn't seem to be the culprit based on the logs given here, but DVDSUB format subtitles do appear to be present. If I recall correctly, DVDSBUB is an image-based format, and Jellyfin may try to use OpenCL to accelerate scaling/conversion/embedding.
> 
> Unfortunately it seems like Intel CPUs prior to Gen 12 have been moved to legacy support in `intel-compute-runtime` according to [their repository](https://github.com/intel/compute-runtime/blob/master/LEGACY_PLATFORMS.md), so it seems like the legacy branch may need to be packaged separately as `intel-compute-runtime-legacy` or something? For now I'm pulling in the version of the package from 24.05 and it's working for me on my i5-8500t system, this is obviously not a long-term solution though.

How did you manage to solve it? this is what i currently do, but it doesnt seem to  work
```nix
  hardware.opengl = {
    # hardware.opengl in 24.05 and older
    enable = true;
    extraPackages = with inputs.nixpkgs-stable.legacyPackages.x86_64-linux; [
      intel-media-driver
      vaapiVdpau
      intel-media-sdk
      intel-compute-runtime
    ];
  };
  ```
```nix
nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-24.05";
```
