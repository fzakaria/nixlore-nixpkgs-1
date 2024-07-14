From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL doesn't work with Nvidia
Date: Sun, 14 Jul 2024 18:14:05 +0000
Message-ID: <325378.c2227438048@nixpkgs.nixlore.dev>
In-Reply-To: <325378@nixpkgs.nixlore.dev>
References: <325378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325378#issuecomment-2227438048
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like
> 
> ```nix
> boot.kernelParams = ["nvidia.NVreg_PreserveVideoMemoryAllocations=1"];
> ```
> 
> solves the issue.
> 
> Thanks to [elFarto/nvidia-vaapi-driver#299 (comment)](https://github.com/elFarto/nvidia-vaapi-driver/issues/299#issuecomment-2227423965)
> 
> Should I close?

If you are no longer experiencing the issue, you can close it.

That kernel parameter is enabled by the `powerManagement.enable` option: https://github.com/NixOS/nixpkgs/blob/f12ee5f64c6a09995e71c9626d88c4efa983b488/nixos/modules/hardware/video/nvidia.nix#L561

As a personal curiosity, does this issue only happen if you suspended the machine? Or does it happen after a clean boot?
