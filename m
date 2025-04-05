From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plymouth: plymouth-switch-root-initramfs run on stage2 systemd
Date: Sat, 05 Apr 2025 14:39:20 +0000
Message-ID: <395008.rc2029888149@nixpkgs.nixlore.dev>
In-Reply-To: <395008.patch.362e9c57a769@nixpkgs.nixlore.dev>
References: <395008@nixpkgs.nixlore.dev> <395008.patch.362e9c57a769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395008#discussion_r2029888149
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -167,12 +167,25 @@ in
> [...]
> +      "halt.target"
> +      "kexec.target"
> +      "poweroff.target"
> +      "reboot.target"
> +      "plymouth-switch-root-initramfs.service"
> +    ];
> +    systemd.services.plymouth-switch-root-initramfs.after = [
> +      "generate-shutdown-ramfs.service"

https://gitlab.freedesktop.org/plymouth/plymouth/-/blob/main/systemd-units/plymouth-switch-root-initramfs.service.in?ref_type=heads#L7

This should be the nixos equivalent, we need to have the shutdown ramfs ready before switching plymouth back into initramfs mode.
