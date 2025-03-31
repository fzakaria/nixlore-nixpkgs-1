From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plymouth: plymouth-switch-root-initramfs run on stage2 systemd
Date: Mon, 31 Mar 2025 22:55:23 +0000
Message-ID: <395008.rc2021884354@nixpkgs.nixlore.dev>
In-Reply-To: <395008.patch.362e9c57a769@nixpkgs.nixlore.dev>
References: <395008@nixpkgs.nixlore.dev> <395008.patch.362e9c57a769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395008#discussion_r2021884354
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -160,12 +160,22 @@ in
> [...]
> +      "halt.target"
> +      "kexec.target"
> +      "poweroff.target"
> +      "reboot.target"
> +      "generate-shutdown-ramfs.service"
> +      "plymouth-switch-root-initramfs.service"
> +    ];
>      systemd.services.systemd-ask-password-plymouth.wantedBy = [ "multi-user.target" ];

It's not obvious to me why these are added in systemd stage 2 and not in stage 1. It's in stage 1 that we'll ask the user for a password to decrypt disks.
