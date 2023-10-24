From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 23:09:09 +0000
Message-ID: <263203.rc1370915630@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370773906@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370773906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370915630
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
> @@ -58,14 +58,9 @@ with lib;
> [...]
> -        # Allow the kernel to find our wrapped modprobe (which searches
> -        # in the right location in the Nix store for kernel modules).
> -        # We need this when the kernel (or some module) auto-loads a
> -        # module.
> -        echo ${pkgs.kmod}/bin/modprobe > /proc/sys/kernel/modprobe
> -      '';
> +    systemd.services.systemd-modules-load.preStart = ''
> +      echo ${pkgs.kmod}/bin/modprobe > /proc/sys/kernel/modprobe

This should probably happen before both systemd-modules-load and systemd-udev. These are the only two things that I can think of that would load kernel modules before sysinit.target
