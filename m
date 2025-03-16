From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Sun, 16 Mar 2025 23:20:20 +0000
Message-ID: <375730.c2727708891@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2727708891
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> i posted above, you should just override the package. For the latest officially released ones you can simply do it like so:
> 
>         hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
>           version = "570.86.16"; # use new 570 drivers
>           sha256_64bit = "sha256-RWPqS7ZUJH9JEAWlfHLGdqrNlavhaR1xMyzs8lJhy9U=";
>           openSha256 = "sha256-DuVNA63+pJ8IB7Tw2gM4HbwlOh1bcDg2AN2mbEU9VPE=";
>           settingsSha256 = "sha256-9rtqh64TyhDF5fFAYiWl3oDHzKJqyOW3abpcf2iNRT8=";
>           usePersistenced = false;
>         };
> this should build successfully with 6.13 kernels.

The Nvidia kernel cannot compile with the latest Nvidia drivers, the bug persists, I have to keep the workaround
