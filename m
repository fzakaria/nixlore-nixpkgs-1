From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-{power,scheduler} use throw rather lib.warn
Date: Fri, 06 Dec 2024 15:02:09 +0000
Message-ID: <357825.rc1873477741@nixpkgs.nixlore.dev>
In-Reply-To: <357825.patch.74c1f7cc37b8@nixpkgs.nixlore.dev>
References: <357825@nixpkgs.nixlore.dev> <357825.patch.74c1f7cc37b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357825#discussion_r1873477741
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -619,8 +619,8 @@ in {
>      xmm7360-pci = throw "Support for the XMM7360 WWAN card was added to the iosm kmod in mainline kernel version 5.18";
>      amdgpu-pro = throw "amdgpu-pro was removed due to lack of maintenance"; # Added 2024-06-16
>      kvdo = throw "kvdo was removed, because it was added to mainline in kernel version 6.9"; # Added 2024-07-08
> -    system76-power = lib.warn "kernelPackages.system76-power is now pkgs.system76-power" pkgs.system76-power; # Added 2024-10-16
> -    system76-scheduler = lib.warn "kernelPackages.system76-scheduler is now pkgs.system76-scheduler" pkgs.system76-scheduler; # Added 2024-10-16
> +    system76-power = throw "kernelPackages.system76-power is now pkgs.system76-power"; # Added 2024-10-16

We have `lib.warnOnInstantiate` now.
