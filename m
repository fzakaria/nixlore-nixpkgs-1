From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sdrplay: blacklist conflicting kernel modules
Date: Wed, 13 Nov 2024 09:28:44 +0000
Message-ID: <267173.rc1839830814@nixpkgs.nixlore.dev>
In-Reply-To: <267173.patch.3f19ae6a7989@nixpkgs.nixlore.dev>
References: <267173@nixpkgs.nixlore.dev> <267173.patch.3f19ae6a7989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267173#discussion_r1839830814
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sdrplay.nix b/nixos/modules/services/misc/sdrplay.nix
> @@ -29,7 +29,9 @@ with lib;
>          RestartSec = "1s";
>        };
>      };
> +
>      services.udev.packages = [ pkgs.sdrplay ];
>  
> +    boot.blacklistedKernelModules = [ "sdr_msi3101" "msi001" "msi2500" ];

```suggestion
    # see https://www.sdrplay.com/community/viewtopic.php?t=2169#p6468
    boot.blacklistedKernelModules = [ "sdr_msi3101" "msi001" "msi2500" ];
```
