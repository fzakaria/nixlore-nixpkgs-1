From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntpd-rs: harden systemd service
Date: Sat, 15 Feb 2025 17:57:26 +0000
Message-ID: <372009.rc1957166365@nixpkgs.nixlore.dev>
In-Reply-To: <372009.patch.543db38741cf@nixpkgs.nixlore.dev>
References: <372009@nixpkgs.nixlore.dev> <372009.patch.543db38741cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372009#discussion_r1957166365
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
> @@ -74,11 +74,64 @@ in
> [...]
> +        PrivateTmp = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;
> +        ProtectKernelLogs = true;
> +        PrivateDevices = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        ProtectSystem = "strict";

If I understand correctly, `ProtectSystem = "strict"` is implied by `DynamicUser = true`, but I think it is fine to add it explicitly.
