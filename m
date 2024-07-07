From: "kurtkilpela" <kurtkilpela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: add efiBootOptionDescription option
Date: Sun, 07 Jul 2024 20:42:11 +0000
Message-ID: <325347.rc1667761147@nixpkgs.nixlore.dev>
In-Reply-To: <325347.rc1667760542@nixpkgs.nixlore.dev>
References: <325347@nixpkgs.nixlore.dev> <325347.rc1667760542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325347#discussion_r1667761147
X-GitHub-Login: kurtkilpela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -38,7 +38,9 @@ let
>  
>      configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
>  
> -    inherit (cfg) consoleMode graceful editor;
> +    inherit (cfg) consoleMode graceful editor efiBootOptionDescription;
> +
> +    setEfiBootOptionDescription = cfg.efiBootOptionDescription != null;

I wasn't sure of how to do that reliably. If `efiBootOptionDescription` is `null`, the substitution logic will not change the value. I could recreate the `"@efiBootOptionDescription@"` string through string concatenation to do the comparison. It seemed a little odd, so I did it this way.
