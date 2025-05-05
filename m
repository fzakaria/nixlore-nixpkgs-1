From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: verify udev rules using udevadm
Date: Mon, 05 May 2025 12:10:15 +0000
Message-ID: <404323.rc2073323580@nixpkgs.nixlore.dev>
In-Reply-To: <404323.patch.1278d56d716d@nixpkgs.nixlore.dev>
References: <404323@nixpkgs.nixlore.dev> <404323.patch.1278d56d716d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404323#discussion_r2073323580
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -147,6 +147,9 @@ let
>            exit 1
>          fi
>  
> +        # Verify all the udev rules
> +        ${lib.getExe' config.systemd.package "udevadm"} verify --resolve-names=never $out

This will break NixOS cross-compilation.
AFAIK the `pkgs.systemd` (not `config.systemd.package`, it won't work properly) should go into `nativeBuildInputs` instead of directly referencing it like this
