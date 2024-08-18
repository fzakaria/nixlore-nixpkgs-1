From: "champloo" <champloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Hyper-V fixes, and Enhanced Guest support option
Date: Sun, 18 Aug 2024 14:13:46 +0000
Message-ID: <300418.rc1720986865@nixpkgs.nixlore.dev>
In-Reply-To: <300418.rc1643678585@nixpkgs.nixlore.dev>
References: <300418@nixpkgs.nixlore.dev> <300418.rc1643678585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418#discussion_r1720986865
X-GitHub-Login: champloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
> @@ -25,40 +28,69 @@ in {
> [...]
> +        initrd.availableKernelModules = [ "hyperv_keyboard" ];
>  
> -      kernelParams = [
> -        "video=hyperv_fb:${cfg.videoMode}" "elevator=noop"
> -      ];
> -    };
> +        kernelParams = [
> +          "video=hyperv_fb:${cfg.videoMode}" "elevator=noop"

I think this should be changed to `Virtual-1` instead. This is mentioned in https://bugs.launchpad.net/ubuntu/+source/linux/+bug/1986713/comments/3 and https://gist.github.com/robert-claypool/af8670b8082e1df020f21fdf57244cbf

I have tried it with `Virtual-1` and the resolution changes correctly.
