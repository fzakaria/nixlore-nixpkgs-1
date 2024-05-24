From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidia_x11.libXNVCtrl: make the shared library available
Date: Fri, 24 May 2024 13:33:49 +0000
Message-ID: <312811.rc1613495768@nixpkgs.nixlore.dev>
In-Reply-To: <312811.patch.4e353b67f667@nixpkgs.nixlore.dev>
References: <312811@nixpkgs.nixlore.dev> <312811.patch.4e353b67f667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312811#discussion_r1613495768
X-GitHub-Login: SomeoneSerge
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

I had another look at the derivation and it actually doesn't seem to depend on `nvidia_x11`, except through `nvidia_x11.settingsVersion`. This makes me question if we actually have to deploy this impurely rather than link directly
