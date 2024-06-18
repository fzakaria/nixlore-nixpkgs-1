From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Hyper-V fixes, and Enhanced Guest support option
Date: Tue, 18 Jun 2024 03:07:24 +0000
Message-ID: <300418.rc1643678585@nixpkgs.nixlore.dev>
In-Reply-To: <300418.patch.213121951d85@nixpkgs.nixlore.dev>
References: <300418@nixpkgs.nixlore.dev> <300418.patch.213121951d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418#discussion_r1643678585
X-GitHub-Login: MatthewCash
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

The video name isn't `hyperv_fb` anymore, but should it even be set with the new driver? I have to use either `Set-VMVideo` on the host or the guest's display settings to configure the resolution; setting it here seems to have no effect.
