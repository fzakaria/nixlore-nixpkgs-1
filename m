From: "higherorderfunctor" <higherorderfunctor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu - radv is not a conformant Vulkan implementation,testing use only.
Date: Tue, 30 Jul 2024 16:29:29 +0000
Message-ID: <330899.c2258748990@nixpkgs.nixlore.dev>
In-Reply-To: <330899@nixpkgs.nixlore.dev>
References: <330899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330899#issuecomment-2258748990
X-GitHub-Login: higherorderfunctor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing the same on unstable with a 380 trying to run `wezterm`, `vkcube-wayland`, and `vulkaninfo`.  Currently at work so cannot grab logs.  I am using `amdvlk`.  I am also using the latest kernel which may be a variable to consider.  I can try testing using the default unstable kernel when home.

```nix
  hardware.amdgpu.amdvlk = {
    enable = true;
    supportExperimental.enable = true;
    settings = {
      AllowVkPipelineCachingToDisk = 1; # ~/.cache/AMD/VkCache
      ShaderCacheMode = 1;
      IFH = 0;
      EnableVmAlwaysValid = 1;
      IdleAfterSubmitGpuMask = 1;
    };
  };

  boot = {
    kernelPackages = pkgs.linuxPackagesFor pkgs.linux_latest;
    initrd.kernelModules = [ "amdgpu" ];
  };
```
