From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-guest: Add required kernel config
Date: Wed, 18 Dec 2024 15:50:40 +0000
Message-ID: <365698.rc1890465011@nixpkgs.nixlore.dev>
In-Reply-To: <365698.rc1888862071@nixpkgs.nixlore.dev>
References: <365698@nixpkgs.nixlore.dev> <365698.rc1888862071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365698#discussion_r1890465011
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
> @@ -57,6 +57,22 @@ in
>      boot.initrd.availableKernelModules = [ "mptspi" ];
>      boot.initrd.kernelModules = optionals pkgs.stdenv.hostPlatform.isx86 [ "vmw_pvscsi" ];
>  
> +    system.requiredKernelConfig =

I based it on https://wiki.archlinux.org/title/VMware/Install_Arch_Linux_as_a_guest
