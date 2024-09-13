From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Fri, 13 Sep 2024 21:59:43 +0000
Message-ID: <302681.rc1759558934@nixpkgs.nixlore.dev>
In-Reply-To: <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.patch.5eace9419485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1759558934
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -3,232 +3,162 @@
> [...]
> -        NotifyAccess = "all"; #may not do anything...
> -        Slice = "system-samba.slice";
> -      };
> -      unitConfig.RequiresMountsFor = "/var/lib/samba";
> -
> -      restartTriggers = [ configFile ];
> -    };
> +  settingsFormat = pkgs.formats.ini { };

Samba settings aren't strict INI so this breaks things - specifically configuring extensions like `fruit:appl = yes` for enabling the Darwin compatibility layer.
