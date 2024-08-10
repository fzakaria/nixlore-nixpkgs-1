From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Sat, 10 Aug 2024 19:15:02 +0000
Message-ID: <332719.rc1712691393@nixpkgs.nixlore.dev>
In-Reply-To: <332719.patch.4620067d79ee@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev> <332719.patch.4620067d79ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#discussion_r1712691393
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc-activation.nix b/nixos/modules/system/etc/etc-activation.nix
> @@ -19,7 +19,7 @@
>            message = "`system.etc.overlay.enable` requires `boot.initrd.systemd.enable`";
>          }
>          {
> -          assertion = (!config.system.etc.overlay.mutable) -> config.systemd.sysusers.enable;
> +          assertion = (!config.system.etc.overlay.mutable) -> (config.systemd.sysusers.enable || config.services.userborn.enable);
>            message = "`system.etc.overlay.mutable = false` requires `systemd.sysusers.enable`";

I think we should also update this message to indicate both options (sysusers or userborn), maybe with some indication of the usual reasons to prefer one or the other.
