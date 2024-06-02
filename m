From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: add missing check for nvidia settings enabled
Date: Sun, 02 Jun 2024 21:32:36 +0000
Message-ID: <316516.rc1623656100@nixpkgs.nixlore.dev>
In-Reply-To: <316516.patch.9b3461e7ae40@nixpkgs.nixlore.dev>
References: <316516@nixpkgs.nixlore.dev> <316516.patch.9b3461e7ae40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316516#discussion_r1623656100
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -285,7 +285,7 @@ in
>              KERNEL=="nvidia_uvm", RUN+="${pkgs.runtimeShell} -c 'mknod -m 666 /dev/nvidia-uvm-tools c $$(grep nvidia-uvm /proc/devices | cut -d \  -f 1) 1'"
>            '';
>            hardware.opengl = {
> -            extraPackages = [ nvidia_x11.out nvidia_x11.settings.libXNVCtrl ];
> +            extraPackages = [ nvidia_x11.out ] ++ (lib.optional (builtins.hasAttr "libXNVCtrl" nvidia_x11.settings) nvidia_x11.settings.libXNVCtrl);

This seems fairly unpredictable, libXNVCtrl being included in the impure deployment depending on nixpkgs overlays rather than explicit nixos attributes. In future, I think a better approach would be to

0) Verify if the library is actually driver-locked and can't be linked via RUNPATHs
1) Introduce a nixos option for "mount libxnvctrl"; the path should be consistent with  whatever resolution is eventually found in the issue about renaming "hardware.opengl" into "hardware.drivers"
2) Option being enabled, we should add an assertion that the passthru attribute exist; the message should say something like "hardware.nvidia.package doesn't expose libXNVCtrl; pick a package that exposes the attribute"
