From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 21:51:09 +0000
Message-ID: <263203.rc1370853181@nixpkgs.nixlore.dev>
In-Reply-To: <263203.rc1370767934@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.rc1370767934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370853181
X-GitHub-Login: lheckemann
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

Firmware won't be loaded until the corresponding module is loaded, and the module won't be loaded without udev (or something else in userspace) causing that, so I think that should be fine.
