From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use libXNVCtrl purely
Date: Fri, 07 Jun 2024 20:46:45 +0000
Message-ID: <318092.rc1631671830@nixpkgs.nixlore.dev>
In-Reply-To: <318092.patch.19960c426dc6@nixpkgs.nixlore.dev>
References: <318092@nixpkgs.nixlore.dev> <318092.patch.19960c426dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318092#discussion_r1631671830
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -285,7 +285,7 @@ in
>              KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm-tools c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 1'"
>            '';
>            hardware.opengl = {
> -            extraPackages = [ nvidia_x11.out ] ++ (lib.optional (builtins.hasAttr "libXNVCtrl" nvidia_x11.settings) nvidia_x11.settings.libXNVCtrl);

This seems redundant since it was added in https://github.com/NixOS/nixpkgs/pull/316516.
