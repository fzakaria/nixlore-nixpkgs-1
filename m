From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Wed, 25 Oct 2023 18:50:44 +0000
Message-ID: <263203.rc1372189175@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370767934@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370767934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1372189175
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -418,18 +418,9 @@ in
> [...]
> -
> -        # Allow the kernel to find our firmware.
> -        if [ -e /sys/module/firmware_class/parameters/path ]; then
> -          echo -n "${config.hardware.firmware}/lib/firmware" > /sys/module/firmware_class/parameters/path
> -        fi
> -      '';
> +    systemd.tmpfiles.rules = [
> +      "w /sys/module/firmware_class/parameters/path - - - - '${config.hardware.firmware}/lib/firmware'"

@lheckemann I was under the impression that the kernel itself would use the contents of `/proc/sys/kernel/modprobe` to load modules when devices requiring them are found. Is that false? Because that would mean that both this and the `systemd-modules-load.preStart` have to happen before stage 2 starts. I could be totally wrong though; maybe it's *only* userspace that causes modules to be loaded?
