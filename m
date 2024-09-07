From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Sat, 07 Sep 2024 08:18:51 +0000
Message-ID: <302681.rc1748004171@nixpkgs.nixlore.dev>
In-Reply-To: <302681.rc1747995323@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.rc1747995323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1748004171
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -252,6 +182,103 @@ in
> [...]
> +
> +          unitConfig.RequiresMountsFor = "/var/lib/samba";
> +
> +          restartTriggers = [ configFile ];
> +        };
> +      })
> +
> +      (lib.mkIf cfg.smbd.enable {

https://github.com/NixOS/nixpkgs/pull/340272
