From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Thu, 06 Jun 2024 14:13:47 +0000
Message-ID: <302681.rc1629639209@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1629639209
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -74,38 +74,22 @@ in
> [...]
> -      openFirewall = mkOption {
> -        type = types.bool;
> -        default = false;
> -        description = ''
> -          Whether to automatically open the necessary ports in the firewall.
> -        '';
> -      };
> +      openFirewall = lib.mkEnableOption "automatically open the necessary ports in the firewall.";

That would now be completed to ``Wether to enable automatically open the necessary ports in the firewall..``.
