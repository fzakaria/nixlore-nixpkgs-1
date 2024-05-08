From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 08:16:52 +0000
Message-ID: <309911.rc1593609523@nixpkgs.nixlore.dev>
In-Reply-To: <309911.rc1593329431@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev> <309911.rc1593329431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#discussion_r1593609523
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -695,6 +697,20 @@ in
>          minsize = "1M";
>        };
>      };
> +
> +    # make sure /run/next-system isn't garbage collected before the next boot
> +    systemd.tmpfiles.rules = [ "L+ /nix/var/nix/gcroots/next-system - - - - /run/next-system" ];
> +
> +    # if /run/next-system exists, activate it before  rebooting

Activation happens in the initrd (at least if systemd-initrd is enabled) which soft-reboot doesn't transition into. Same reason why we do activation in the initrd before transitioning into stage-2.

If we don't do this the new system will never get activated
