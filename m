From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add support for soft-reboot
Date: Wed, 08 May 2024 21:13:03 +0000
Message-ID: <309911.rc1594698273@nixpkgs.nixlore.dev>
In-Reply-To: <309911.rc1594458178@nixpkgs.nixlore.dev>
References: <309911@nixpkgs.nixlore.dev> <309911.rc1594458178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309911#discussion_r1594698273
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

Well, the ordering from `prepare-kexec` isn't exactly relevant, because it isn't really ordered against anything at all except `kexec` itself. I would think we would want activation to happen as late as possible, i.e. after as much as possible has shut down. Maybe this doesn't matter; it would just mimic an actual reboot better if activation happened when everything was shut down.
