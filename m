From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plymouth: plymouth-switch-root-initramfs run on stage2 systemd
Date: Mon, 31 Mar 2025 22:55:55 +0000
Message-ID: <395008.rc2021884723@nixpkgs.nixlore.dev>
In-Reply-To: <395008.patch.362e9c57a769@nixpkgs.nixlore.dev>
References: <395008@nixpkgs.nixlore.dev> <395008.patch.362e9c57a769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395008#discussion_r2021884723
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -160,12 +160,22 @@ in
> [...]
> +    ];
>      systemd.services.systemd-ask-password-plymouth.wantedBy = [ "multi-user.target" ];
>      systemd.paths.systemd-ask-password-plymouth.wantedBy = [ "multi-user.target" ];
>  
>      # Prevent Plymouth taking over the screen during system updates.
>      systemd.services.plymouth-start.restartIfChanged = false;
>  
> +    systemd.shutdownRamfs.storePaths = [ "${plymouth}/libexec/plymouth/plymouthd-fd-escrow" ];

See https://gitlab.archlinux.org/archlinux/packaging/packages/plymouth/-/commit/7fc3620a1b3d2e809a429e02f954b73e33ae46f7.
