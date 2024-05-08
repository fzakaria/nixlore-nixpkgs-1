From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 18:19:46 +0000
Message-ID: <309911.rc1594458178@nixpkgs.nixlore.dev>
In-Reply-To: <309911.patch.d200a0131586@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev> <309911.patch.d200a0131586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#discussion_r1594458178
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -695,6 +697,20 @@ in
> [...]
>        };
>      };
> +
> +    # make sure /run/next-system isn't garbage collected before the next boot
> +    systemd.tmpfiles.rules = [ "L+ /nix/var/nix/gcroots/next-system - - - - /run/next-system" ];
> +
> +    # if /run/next-system exists, activate it before  rebooting
> +    systemd.services.systemd-soft-reboot-activate-next-system = {

What happened to doing this in `ExecStartPre` in `systemd-soft-reboot.service` with a `-` in the front of the command? That seemed quite elegant to me. With a new unit, I'm less sure that the unit ordering is right.
