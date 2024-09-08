From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Sun, 08 Sep 2024 11:14:52 +0000
Message-ID: <302681.rc1749191301@nixpkgs.nixlore.dev>
In-Reply-To: <302681.rc1749007905@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.rc1749007905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1749191301
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -3,35 +3,12 @@
> [...]
>  
> -  configFile = pkgs.writeText "smb.conf"
> -    (if cfg.configText != null then cfg.configText else
> -    ''
> -      [global]
> -      security = ${cfg.securityType}
> -      passwd program = /run/wrappers/bin/passwd %u
> -      invalid users = ${smbToString cfg.invalidUsers}

Fix available here: https://github.com/NixOS/nixpkgs/pull/340500
