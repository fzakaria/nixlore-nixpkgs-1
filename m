From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Sat, 01 Jun 2024 19:56:03 +0000
Message-ID: <312811.rc1623274036@nixpkgs.nixlore.dev>
In-Reply-To: <312811.patch.4e353b67f667@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.patch.4e353b67f667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1623274036
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -285,7 +285,7 @@ in
>              KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm-tools c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 1'"
>            '';
>            hardware.opengl = {
> -            extraPackages = [ nvidia_x11.out ];
> +            extraPackages = [ nvidia_x11.out nvidia_x11.settings.libXNVCtrl ];

:exclamation:  This will break things. Depending on config ( `useSettings` or `nvidiaSettings` ) `nvidia_x11.settings` might be a empty set.  See https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/nvidia-x11/generic.nix#L215
This should handle that case or be reverted.
