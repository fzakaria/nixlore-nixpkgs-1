From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 21:30:00 +0000
Message-ID: <263203.rc1370837307@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370773906@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370773906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370837307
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

If it can really happen arbitrarily early, then this should probably already be done in the initrd. I had a case where a test failed, but setting this as preStart for systemd-modules-load fixed it.
