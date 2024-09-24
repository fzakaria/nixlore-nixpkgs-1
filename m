From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NVIDIA proprietary drivers fail on Wayland with the latest Linux kernel in NixOS unstable (24.11)
Date: Tue, 24 Sep 2024 11:28:31 +0000
Message-ID: <343774.c2370998157@nixpkgs.nixlore.dev>
In-Reply-To: <343774@nixpkgs.nixlore.dev>
References: <343774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343774#issuecomment-2370998157
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Same issue here, I found workaround trick [here](https://bbs.archlinux.org/viewtopic.php?id=299450).
> 
> I'd like to try this trick, but I am a beginner with NixOS, and I don't know how to apply patches to the open kernel module.

I created a patch using the following commands from [the pull request submitted by leigh123linux](https://github.com/NVIDIA/open-gpu-kernel-modules/pull/692): 

```bash
git clone https://github.com/leigh123linux/open-gpu-kernel-modules.git -b 611_drm_change 
cd open-gpu-kernel-modules 
git diff HEAD^1 > kernel-modules.patch
```

Then I applied the patch with the following settings:

```nix
hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.beta.overrideAttrs {
  open = config.boot.kernelPackages.nvidiaPackages.beta.open.overrideAttrs {
    patches = [ ./kernel-modules.patch ];
  };
};
```

This change did not have any effect; SDDM still does not work properly.
