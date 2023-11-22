From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: load `nvidia-uvm` kernel module via `softdep`
Date: Wed, 22 Nov 2023 23:09:52 +0000
Message-ID: <267335.rc1402787138@nixpkgs.nixlore.dev>
In-Reply-To: <267335.patch.04e0afde58d1@nixpkgs.nixlore.dev>
References: <267335@nixpkgs.nixlore.dev> <267335.patch.04e0afde58d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267335#discussion_r1402787138
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -261,7 +261,9 @@ in {
>          ];
>          boot = {
>            blacklistedKernelModules = ["nouveau" "nvidiafb"];
> -          kernelModules = [ "nvidia-uvm" ];
> +          extraModprobeConfig = ''

Also maybe add a comment explaining why it's not `kernelModules`. The `modprobe.d.xml` link might be helpful too
