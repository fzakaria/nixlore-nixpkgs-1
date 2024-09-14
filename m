From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Sat, 14 Sep 2024 08:27:24 +0000
Message-ID: <302681.rc1759696063@nixpkgs.nixlore.dev>
In-Reply-To: <302681.rc1759558934@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.rc1759558934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1759696063
X-GitHub-Login: anthonyroussel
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

Hello! Thank you for the feedback.

Could you provide an example where this configuration isn’t working as expected, please?

To configure `fruit:appl = yes` for `vfs_fruit`, you can use this syntax:

```nix
services.samba.settings.global."fruit:appl" = "yes";
```
