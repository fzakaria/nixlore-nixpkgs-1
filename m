From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Thu, 06 Jun 2024 14:10:16 +0000
Message-ID: <302681.rc1629629423@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1629629423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -3,35 +3,12 @@
> [...]
> -      passwd program = /run/wrappers/bin/passwd %u
> -      invalid users = ${smbToString cfg.invalidUsers}
> -
> -      ${cfg.extraConfig}
> -
> -      ${smbToString (map shareConfig (attrNames cfg.shares))}
> -    '');
> +  samba = cfg.package;

While we are at it, please drop this very generic variable and replace all occurences with cfg.package
