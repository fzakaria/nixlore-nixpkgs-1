From: "sagikazarmark" <sagikazarmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL doesn't work with Nvidia
Date: Wed, 30 Oct 2024 21:58:33 +0000
Message-ID: <325378.c2448507651@nixpkgs.nixlore.dev>
In-Reply-To: <325378@nixpkgs.nixlore.dev>
References: <325378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325378#issuecomment-2448507651
X-GitHub-Login: sagikazarmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, this is what solved the problem for me in the end:

```
  boot.kernelParams = [
    # Required to make OpenCL (and Davinci Resolve) work
    # https://github.com/NixOS/nixpkgs/issues/325378#issuecomment-2212732797
    # https://github.com/NixOS/nixpkgs/issues/324252#issuecomment-2205385051
    "nvidia.NVreg_EnableGpuFirmware=0"
  ];

  hardware.nvidia = {
    powerManagement = {
      enable = true;
      finegrained = true;
    };

    # Required to make OpenCL (and Davinci Resolve) work
    open = false;

    # Required for Wayland
    modesetting.enable = true;
  };
```
